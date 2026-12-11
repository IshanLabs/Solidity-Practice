// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

abstract contract Vehicle{
    function getSpeed() public pure virtual returns(uint256);
}

contract Car is Vehicle {
    function getSpeed() public pure override returns(uint256){
        return 120;
    }
}

contract Bike is Vehicle {
    function getSpeed() public pure override returns(uint256){
        return 80;
    }
}