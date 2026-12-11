// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract Bank{
    address public owner;
    uint256 public balance;

    constructor(){
        owner = msg.sender;
    }
    function getBankType() public pure virtual returns(string memory) {
        return "General Bank";
    }
    function getBalance() public view returns(uint256){
        return balance;
    }
}

contract SavingsBank is Bank{
    function deposit(uint256 amount) public{
        balance += amount;
    }
    function getBankType() public pure override returns(string memory) {
        return "Savings Bank";
    }
}