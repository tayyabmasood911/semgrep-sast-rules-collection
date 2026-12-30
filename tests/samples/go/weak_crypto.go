package main

import (
	"crypto/md5"
	"crypto/sha256"
)

func badHash(data []byte) {
	// ruleid: go-weak-cryptographic-hash
	md5.Sum(data)
}

func goodHash(data []byte) {
	// ok: go-weak-cryptographic-hash
	sha256.Sum256(data)
}
