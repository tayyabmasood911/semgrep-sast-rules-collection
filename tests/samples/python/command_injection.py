import os
import subprocess


def bad_run_shell(cmd):
    # ruleid: python-command-injection-shell-true
    subprocess.run(cmd, shell=True)


def bad_system(cmd):
    # ruleid: python-command-injection-shell-true
    os.system(cmd)


def good_run_list(arg):
    # ok: python-command-injection-shell-true
    subprocess.run(["echo", arg], check=True)
