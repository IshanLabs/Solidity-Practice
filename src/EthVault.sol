// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract EthVault {

    mapping(address => uint256) public balances;


    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() external {
        require(balances[msg.sender] > 0, 'Insufficient balance');
        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;
        (bool success,) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
    }

    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}