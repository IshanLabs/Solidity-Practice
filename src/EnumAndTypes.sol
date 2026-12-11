// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

type OrderAmount is uint256;

contract TypePractice {

    enum OrderStatus {
        Pending,
        Shipped,
        Delivered,
        Cancelled
    }

    OrderStatus public status;
    OrderAmount public amount;

    function setAmount(uint256 _amount) public {
        amount = OrderAmount.wrap(_amount);
    }

    function getAmount() public view returns (uint256) {
        return OrderAmount.unwrap(amount);
    }

    function shipOrder() public{
        status = OrderStatus.Shipped;
    }

    function deliverOrder() public{
        status = OrderStatus.Delivered;
    }

    function isDelivered() public view returns (bool) {
        return status == OrderStatus.Delivered;
    }
}