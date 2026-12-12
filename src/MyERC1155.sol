// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import "./interfaces/IERC1155Receiver.sol";

contract MyERC1155 {
    error TransferToZeroAddress();
    error InsufficientBalance();
    error NotAuthorized();
    error NotOwner();

    mapping(uint256 => mapping(address => uint256)) private balances;
    mapping(address => mapping(address => bool)) private isApprovedForAll;

    event TransferSingle(address indexed operator, address indexed from, address indexed to, uint256 id, uint256 value);
    event TransferBatch(address indexed operator, address indexed from, address indexed to, uint256[] ids, uint256[] amounts);
    event ApprovalForAll(address indexed account, address indexed operator, bool approved);

    address public immutable owner;

    constructor(){
        owner = msg.sender;
    }

    function balanceOf(address account, uint256 id) public view returns (uint256) {
        if(account == address(0)){
            revert TransferToZeroAddress();
        }
        return balances[id][account];
    }

    function mint(address to, uint256 id, uint256 amount, bytes memory data) external {
        if(to == address(0)) {
            revert TransferToZeroAddress();
        }
        if (msg.sender != owner){
            revert NotOwner();
        } 
        balances[id][to] += amount;
        emit TransferSingle(msg.sender, address(0), to, id, amount);
        if (to.code.length > 0) {
            bytes4 response = IERC1155Receiver(to).onERC1155Received(msg.sender, address(0), id, amount, data);

            if (response != IERC1155Receiver.onERC1155Received.selector) {
                revert("Invalid receiver");
            }
        }
    }

    function burn(address from, uint256 id, uint256 amount) external {
        if (!(msg.sender == from || isApprovedForAll[from][msg.sender])) {
            revert NotAuthorized();
        }

        if (balances[id][from] < amount) {
            revert InsufficientBalance();
        }

        balances[id][from] -= amount;

        emit TransferSingle(msg.sender, from, address(0), id, amount);
    }

    function safeTransferFrom(address from, address to, uint256 id, uint256 amount, bytes memory data) external {
        if(to == address(0)) {
            revert TransferToZeroAddress();
        }
        if(balances[id][from] < amount) {
            revert InsufficientBalance();
        }
        if(!(msg.sender == from || isApprovedForAll[from][msg.sender])) {
            revert NotAuthorized();
        }

        balances[id][from] -= amount;
        balances[id][to] += amount;
        emit TransferSingle(msg.sender, from, to, id, amount);
        if (to.code.length > 0) {
            bytes4 response = IERC1155Receiver(to).onERC1155Received(msg.sender, from, id, amount, data);
            if (response != IERC1155Receiver.onERC1155Received.selector) {
                revert("Invalid receiver");
            }
        }
    }

    function safeBatchTransferFrom(address from, address to, uint256[] memory ids, uint256[] memory amounts, bytes memory data) external {
        if (from == address(0) || to == address(0)) {
            revert TransferToZeroAddress();
        }
        if (ids.length != amounts.length) {
            revert("Length mismatch");
        }
        if (!(msg.sender == from || isApprovedForAll[from][msg.sender])) {
            revert NotAuthorized();
        }
        for (uint256 i = 0; i < ids.length; i++) {
            if (balances[ids[i]][from] < amounts[i]) {
                revert InsufficientBalance();
            }

            balances[ids[i]][from] -= amounts[i];
            balances[ids[i]][to] += amounts[i];
        }
        emit TransferBatch(msg.sender, from, to, ids, amounts);

        if (to.code.length > 0) {
            bytes4 response = IERC1155Receiver(to).onERC1155BatchReceived(msg.sender, from, ids, amounts, data);
            if (response != IERC1155Receiver.onERC1155BatchReceived.selector) {
                revert("Invalid receiver");
            }
        }
    }

    function setApprovalForAll(address operator, bool approved) external {
        if(msg.sender == operator) {
            revert NotAuthorized();
        }

        isApprovedForAll[msg.sender][operator] = approved;
        emit ApprovalForAll(msg.sender, operator, approved);
    }
}