// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/Sha256.sol";

contract Sha256Test is Test {
    Sha256Precompile sha256Precompile;

    function setUp() public {
        sha256Precompile = new Sha256Precompile();
    }

    function testHashString() public view {
        string memory input = "Hello, world!";
        bytes32 expectedHash = 0x315f5bdb76d078c43b8ac0064e4a0164612b1fce77c869345bfc94c75894edd3;
        bytes32 actualHash = sha256Precompile.hashString(input);
        assertEq(actualHash, expectedHash);
    }
}