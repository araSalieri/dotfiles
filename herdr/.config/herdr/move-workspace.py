#!/usr/bin/python3
"""Move the active herdr workspace up or down in the sidebar: move-workspace.py up|down"""
import json, os, socket, sys


def call(method, params):
    with socket.socket(socket.AF_UNIX) as s:
        s.connect(os.environ["HERDR_SOCKET_PATH"])
        s.sendall(json.dumps({"id": "move", "method": method, "params": params}).encode() + b"\n")
        reply = json.loads(s.makefile().readline())
    if "error" in reply:
        sys.exit(reply["error"]["message"])
    return reply["result"]


def plan(workspaces, active, step):
    # worktrees of one repo move as one block, like dragging does
    groups = {}
    for w in workspaces:
        tree = w.get("worktree")
        groups.setdefault(tree["repo_key"] if tree else w["workspace_id"], []).append(w)
    groups = list(groups.values())
    i = next(i for i, g in enumerate(groups) if any(w["workspace_id"] == active for w in g))
    if not 0 <= i + step < len(groups):
        return None
    block = sorted(groups[i], key=lambda w: bool(w.get("worktree") and w["worktree"]["is_linked_worktree"]))
    anchor = i - 1 if step < 0 else i + 2
    return {
        "workspace_ids": [w["workspace_id"] for w in block],
        "before_workspace_id": groups[anchor][0]["workspace_id"] if anchor < len(groups) else None,
    }


if __name__ == "__main__":
    step = {"up": -1, "down": 1}[sys.argv[1]]
    params = plan(call("workspace.list", {})["workspaces"], os.environ["HERDR_ACTIVE_WORKSPACE_ID"], step)
    if params:
        call("workspace.move_block", params)
