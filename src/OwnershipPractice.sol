// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract OwnershipPractice {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function withdraw() external onlyOwner {
        uint256 amount = address(this).balance;
        (bool success,) = payable(owner).call{value: amount}("");
        require(success, "Transfer failed");
    }

    function changeOwner(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid address");
        owner = newOwner;
    }

    function getOwner() external view returns (address) {
        return owner;
    }
    
    receive() external payable {

    }
}