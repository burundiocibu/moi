#!/usr/bin/env python3
# sudo ./treelog.py 1234
import json, subprocess, sys, threading

root = int(sys.argv[1])
pids = {root}
lock = threading.Lock()

def track_forks():
    p = subprocess.Popen(["eslogger", "fork", "exit"], stdout=subprocess.PIPE, text=True)
    for line in p.stdout:
        ev = json.loads(line)
        e = ev["event"]
        parent = ev["process"]["audit_token"]["pid"]
        with lock:
            if "fork" in e and parent in pids:
                pids.add(e["fork"]["child"]["audit_token"]["pid"])
            elif "exit" in e:
                pids.discard(parent)   # PIDs get reused; drop them on exit

threading.Thread(target=track_forks, daemon=True).start()

log = subprocess.Popen(["log", "stream", "--style", "ndjson", "--level", "debug"],
                       stdout=subprocess.PIPE, text=True)
for line in log.stdout:
    if not line.startswith("{"):
        continue
    m = json.loads(line)
    with lock:
        hit = m.get("processID") in pids
    if hit:
        print(f'{m["timestamp"]} [{m["processID"]}] {m.get("process", "")}: {m["eventMessage"]}')