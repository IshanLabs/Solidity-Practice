// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract ConstructorPractice {

    uint256 constant PRECISION = 1e18;
    address immutable owner;
    uint256 immutable deploymentTime;
    uint256 count;

    constructor(){
        owner = msg.sender;
        deploymentTime = block.timestamp;
    }
    
    function countIncrement(uint256 amt) external{
        count = count + amt;
    }
}