"""A server that stops cleanly: prints `ready`, runs until asked to stop,
prints `bye` and exits 0.

`I stop` asks politely first: SIGTERM on Linux and macOS, CTRL_BREAK on
Windows. Python reports CTRL_BREAK as SIGBREAK, which exists on Windows only.
Output goes to a pipe, which Python buffers, so every print flushes: without
it the test would never see `ready`.
"""
import signal
import time

stopping = False


def stop(signum, frame):
    global stopping
    stopping = True


for name in ("SIGINT", "SIGTERM", "SIGBREAK"):
    if hasattr(signal, name):
        signal.signal(getattr(signal, name), stop)

print("ready", flush=True)
while not stopping:
    time.sleep(0.1)
print("bye", flush=True)
