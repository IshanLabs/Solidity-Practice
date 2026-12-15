// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract Escrow{
    error OnlyBuyerCanDeposit();
    error OnlyBuyerCanConfirm();
    error ZeroEth();
    error StateMustBeFunded();
    error StateMustBeCreated();
    error NotApproved();
    error TransferFailed();
    error InvalidBuyer();
    error InvalidSeller();
    error SameParticipants();

    enum State{
        Created,
        Funded,
        Approved,
        Released
    }
    State public state;

    address public buyer;
    address public seller;

    uint256 public amount;

    constructor(address _buyer, address _seller) {
        if (_buyer == address(0)) revert InvalidBuyer();
        if (_seller == address(0)) revert InvalidSeller();
        if (_buyer == _seller) revert SameParticipants();
        buyer = _buyer;
        seller = _seller;
        state = State.Created;
    }

    function deposit() external payable{
        if(msg.sender != buyer){
            revert OnlyBuyerCanDeposit();
        }
        if(msg.value == 0){
            revert ZeroEth();
        }
        if(state != State.Created){
            revert StateMustBeCreated();
        }
        amount = msg.value;
        state = State.Funded;
    }

    function confirm() external {
        if(msg.sender != buyer){
            revert OnlyBuyerCanConfirm();
        }
        if(state != State.Funded){
            revert StateMustBeFunded();
        }
        state = State.Approved;
    }

    function release() external{
        if(state != State.Approved){
            revert NotApproved();
        }
        state = State.Released;
        (bool success,) = seller.call{value:amount}("");
        if(success == false){
            revert TransferFailed();
        }
    }

}