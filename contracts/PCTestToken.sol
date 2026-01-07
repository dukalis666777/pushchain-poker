// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract PCTestToken {
    uint256 public value;

    constructor() {
        value = 0;
    }

    function increment() external {
        value += 1;
    }
}
