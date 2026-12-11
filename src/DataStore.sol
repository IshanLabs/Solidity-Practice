// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract DataStore{
    uint256 number = 10;
    function setValue(uint256 _number) external {
        number = _number;
    }
    function getValue() external view returns(uint256){
        return number;
    }
}