// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract BankV3{
    uint256 private balance;
    uint256 private depositCount;
    uint256 private withdrawalCount;

    error InsufficientBalance(uint256 available, uint256 requested);
    error TransferFailed();
    error ZeroDeposit();
    error ZeroWithdrawal();

    function deposit() external payable{
        if (msg.value == 0) {
            revert ZeroDeposit();
        }
        balance += msg.value;
        depositCount++;
    }

    function withdraw(uint256 ethAmount) public {
        if (ethAmount > balance) {
            revert InsufficientBalance({available: balance, requested: ethAmount});
        }
        if (ethAmount == 0) {
            revert ZeroWithdrawal();
        }
        balance -= ethAmount;
        withdrawalCount++;
        (bool success,) = payable(msg.sender).call{value:ethAmount}("");    
        if (!success) {
            revert TransferFailed();
        }
    }
    function getBalance() public view returns(uint256){
        return balance;
    }
}