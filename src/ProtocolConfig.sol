
 // SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract ProtocolConfig {
    address public owner;
    bool public paused;
    uint256 public withdrawalFeeBps;

    constructor() {
        owner = msg.sender;
        withdrawalFeeBps = 200;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function setWithdrawalFee(uint256 newFee) external onlyOwner {
        require(newFee <= 1000, "Fee too high");
        withdrawalFeeBps = newFee;
    }

    function pause() external onlyOwner {
        paused = true;
    }

    function unpause() external onlyOwner {
        paused = false;
    }
}
