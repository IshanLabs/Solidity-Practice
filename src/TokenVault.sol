// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import './interfaces/IERC20.sol';

contract TokenVault{
    error NotEnoughBalance();
    error TransferFailed();

    mapping(address => uint256) deposited;

    address token;

    constructor(address tokenAddress){
        token = tokenAddress;
    }

    function deposit(uint256 amount) external{
        bool success = IERC20(token).transferFrom(msg.sender, address(this), amount);
        if(!success){
            revert TransferFailed();
        }
        deposited[msg.sender] += amount;
    }
    function withdraw(uint256 amount) external{
        if(amount > deposited[msg.sender]){
            revert NotEnoughBalance();
        }
        deposited[msg.sender] -= amount;
        bool success = IERC20(token).transfer(msg.sender,amount);
        if(!success){
            revert TransferFailed();
        }
    }
}