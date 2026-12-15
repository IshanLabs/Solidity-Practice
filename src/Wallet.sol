// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Wallet {
    error AlreadyInitialized();
    error InvalidOwner();
    error NotOwner();
    error InsufficientBalance();
    error TransferFailed();

    address public owner;
    uint256 public balance;
    bool private initialized;

    function initialize(address _owner) external {
        if(initialized){
            revert AlreadyInitialized();
        }
        if(_owner == address(0)){
            revert InvalidOwner();
        }

        initialized = true;
        owner = _owner;
    }

    function deposit() external payable {
        balance += msg.value;
    }

    function withdraw(uint256 amount) external {
        if(msg.sender != owner){
            revert NotOwner();
        }
        if(amount >= address(this).balance){
            revert InsufficientBalance();
        }
        (bool success,) = payable(owner).call{value: amount}("");
        if(!success){
            revert TransferFailed();
        }
        
        balance -= amount;
    }

    receive() external payable {
        balance += msg.value;
    }
}
