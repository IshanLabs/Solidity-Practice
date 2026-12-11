// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract EthHandler {

    uint256 public totalReceived;
    uint256 public receiveCalls;
    uint256 public fallbackCalls;

    receive() external payable {
        totalReceived += msg.value;
        receiveCalls++;
    }
    fallback() external payable{
        totalReceived += msg.value;
        fallbackCalls++;
    }
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}