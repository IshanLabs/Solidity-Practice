// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract ModifierExercise {

    address public owner;
    uint256 public count;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    modifier validCount() {
        require(count < 10, "Count is not valid");
        _;
    }

    modifier minimumIncreament(uint256 amount) {
        require(amount >= 2, "Amount too low");
        _;
    }

    function increment(uint256 amount) external onlyOwner validCount minimumIncreament(amount) {
        count += amount;
    }
}