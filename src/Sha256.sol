// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Sha256Precompile {
    // Address of the SHA256 precompiled contract
    address private constant SHA256_ADDRESS = address(0x2);

    // Function to call the SHA256 precompiled contract using inline assembly
    function computeSha256(bytes memory data) public view returns (bytes32 hash) {
        // Allocate memory for the result (32 bytes for SHA256 hash)
        assembly {
            // Get pointer to free memory
            let ptr := mload(0x40)
            
            // Store input data length and data
            let inputLen := mload(data)
            let inputPtr := add(data, 32)
            
            // Perform staticcall to SHA256 precompiled contract
            let success := staticcall(
                gas(),              // Forward all available gas
                0x2,               // SHA256 precompiled contract address
                inputPtr,          // Input data pointer
                inputLen,          // Input data length
                ptr,               // Output pointer
                32                 // Expected output size (32 bytes for SHA256)
            )
            
            // Check if the call was successful
            if iszero(success) {
                revert(0, 0)
            }
            
            // Load the result into hash
            hash := mload(ptr)
            
            // Update free memory pointer
            mstore(0x40, add(ptr, 32))
        }
    }

    // Helper function to hash a string
    function hashString(string memory input) public view returns (bytes32) {
        return computeSha256(abi.encodePacked(input));
    }
}