package main

import (
	"crypto/sha256"
	"fmt"
)

func main() {
	input := []byte("Hello, world!")

	h := sha256.Sum256(input)

	// 315f5bdb76d078c43b8ac0064e4a0164612b1fce77c869345bfc94c75894edd3
	fmt.Printf("SHA256 hash of '%s': %x\n", input, h)
}
