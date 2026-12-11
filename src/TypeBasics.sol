// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.18;

contract TypeBasics {
    uint256 number = 10;
    bool active = true;
    address owner = msg.sender;

    function copyNumber() public view returns(uint256, uint256) {
        uint256 temp = number;
        temp = 50;
        return (temp, number);
    }

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }
    function getNumber() public view returns(uint256) {
        return number;
    }
}