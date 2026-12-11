// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

type PaymentAmount is uint256;  

contract Payment{
    enum PaymentStatus{
        Pending,
        Completed,
        Failed
    }

    PaymentStatus public status;
    PaymentAmount public amount;

    function setPaymentAmount(uint256 _amount) public{
        amount = PaymentAmount.wrap(_amount);
    }
    function getPaymentAmount() public view returns (uint256){
        return PaymentAmount.unwrap(amount);
    }
    function completePayment() public{
        require(status == PaymentStatus.Pending, "Payment is not pending");
        status = PaymentStatus.Completed;
    }
    function isCompleted() public view returns (bool){
        return status == PaymentStatus.Completed;
    }
}