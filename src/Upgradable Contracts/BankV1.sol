
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BankV1 {
    bool private s_initialized;
    address public owner;
    mapping(address => uint256) public balances;
    uint256 public totalDeposits;

    error AlreadyInitialized();
    error InvalidOwner();
    error ZeroDeposit();

    function initialize(address initialOwner) external {
        if (s_initialized) revert AlreadyInitialized();
        if (initialOwner == address(0)) revert InvalidOwner();

        s_initialized = true;
        owner = initialOwner;
    }

    function deposit() external payable {
        if (msg.value == 0) revert ZeroDeposit();

        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
    }
}
