// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract MyERC1155 {
    mapping(uint256 => mapping(address => uint256)) private balances;

    function balanceOf(address account, uint256 id) public view returns (uint256) {
        return balances[id][account];
    }

    function mint(address to, uint256 id, uint256 amount) external {
        require(to != address(0), "Invalid address");
        balances[id][to] += amount;
    }

    function safeTransferFrom(
        address from,
        address to,
        uint256 id,
        uint256 amount
    ) external {
        require(to != address(0), "Invalid address");
        require(balances[id][from] >= amount, "Insufficient balance");

        balances[id][from] -= amount;
        balances[id][to] += amount;
    }
}