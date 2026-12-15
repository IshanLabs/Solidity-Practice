// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract Timelock {
    error NotOwner();
    error OperationAlreadyScheduled();
    error OperationDoesNotExist();
    error OperationAlreadyCancelled();
    error OperationAlreadyExecuted();
    error DelayNotPassed();
    error TransactionFailed();

    address public owner;
    uint256 public constant MIN_DELAY = 1 days;

    struct Operation {
        address target;
        uint256 value;
        uint256 executeAfter;
        bool executed;
        bool cancelled;
        bytes data;
    }

    mapping(bytes32 => Operation) public operations;

    constructor() {
        owner = msg.sender;
    }
    
    modifier onlyOwner(){
        if(msg.sender != owner){
            revert NotOwner();
        }
        _;
    }

    function schedule(bytes32 operationId, address target, uint256 value, bytes calldata data) external onlyOwner {
        
        if (operations[operationId].executeAfter != 0) {
            revert OperationAlreadyScheduled();
        }

        operations[operationId].executeAfter = block.timestamp + MIN_DELAY;
        operations[operationId].target = target;
        operations[operationId].value = value;
        operations[operationId].data = data;
    }

    function execute(bytes32 operationId) external {
        if(operations[operationId].executeAfter == 0){
            revert OperationDoesNotExist();
        }
        if(operations[operationId].cancelled == true){
            revert OperationAlreadyCancelled();
        }
        if(operations[operationId].executed == true){
            revert OperationAlreadyExecuted();
        }
        if(operations[operationId].executeAfter > block.timestamp){
            revert DelayNotPassed();
        }

        operations[operationId].executed = true;

        (bool success,) = address(operations[operationId].target).call{value:operations[operationId].value}(operations[operationId].data);
        if(!success){
            revert TransactionFailed();
        }
    }

    function cancel(bytes32 operationId) external onlyOwner{
        if(operations[operationId].executeAfter == 0){
            revert OperationDoesNotExist();
        }
        if(operations[operationId].cancelled == true){
            revert OperationAlreadyCancelled();
        }
        if(operations[operationId].executed == true){
            revert OperationAlreadyExecuted();
        }
        operations[operationId].cancelled = true;
    }

    receive() external payable {

    }
}