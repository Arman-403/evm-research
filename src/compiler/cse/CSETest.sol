// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract CSETest {
    function a() external pure returns (bytes32 v1, bytes32 v2) {
        assembly {
            let x := mload(0x40)
            mstore(x, 100)

            let h := keccak256(x, 32)
            v1 := h
            v2 := h
        }
    }
}
