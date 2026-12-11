// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {IProtocolConfig} from "./interfaces/IProtocolConfig.sol";
import {FeeCalculator} from "./FeeCalculator.sol";

contract FundManager {
    IProtocolConfig public protocolConfig;

    mapping(address => uint256) public balances;

    uint256 public totalUserBalances;
    uint256 public totalFeesCollected;

    constructor(address _protocolConfig) {
        protocolConfig = IProtocolConfig(_protocolConfig);
    }

    function deposit() external payable {
        require(!protocolConfig.paused(), "Protocol paused");
        require(msg.value > 0, "Zero deposit");

        balances[msg.sender] += msg.value;
        totalUserBalances += msg.value;
    }

    function withdraw(uint256 amount) external {
        require(!protocolConfig.paused(), "Protocol paused");
        require(amount > 0, "Zero withdrawal");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        uint256 fee = FeeCalculator.calculateFee(
            amount,
            protocolConfig.withdrawalFeeBps()
        );

        uint256 amountToSend = amount - fee;

        balances[msg.sender] -= amount;
        totalUserBalances -= amount;
        totalFeesCollected += fee;

        (bool success,) = payable(msg.sender).call{value: amountToSend}("");
        require(success, "Transfer failed");
    }
}