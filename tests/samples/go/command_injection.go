package main

import (
	"fmt"
	"os/exec"
)

func badExec(arg string) {
	// ruleid: go-command-injection-shell
	exec.Command("sh", "-c", fmt.Sprintf("echo %s", arg))
}

func goodExec(arg string) {
	// ok: go-command-injection-shell
	exec.Command("echo", arg)
}
