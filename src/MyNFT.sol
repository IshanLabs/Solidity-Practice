// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract MyNFT{
    error TransferToZeroAddress();
    error TokenAlreadyMinted();
    error TokenDoesNotExist();
    error IncorrectFromAddress();
    error Unauthorized();
    error NotOwner();
    error OwnerCannotBeOperator();

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved);

    mapping(uint256 => address) private owners;
    mapping(address => uint256) private balances;
    mapping(uint256 => address) private tokenApprovals;
    mapping(address => mapping(address => bool)) private operatorApprovals;

    address public owner;
    
    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) {
            revert NotOwner();
        }
        _;
    }

    function ownerOf(uint256 tokenId) external view returns (address) {
        address _owner = owners[tokenId];
        if(_owner == address(0)){
            revert TokenDoesNotExist();
        }
        return _owner;
    }

    function balanceOf(address _owner) external view returns (uint256) {
        if(_owner == address(0)) revert TransferToZeroAddress();
        return balances[_owner];
    }

    function mint(address to, uint256 tokenId) external onlyOwner {
        if(to == address(0)) {
            revert TransferToZeroAddress();
        }
        if(owners[tokenId] != address(0)) {
            revert TokenAlreadyMinted();
        }   
        owners[tokenId] = to;
        balances[to] += 1;
        emit Transfer(address(0), to, tokenId);
    }

    function transferFrom(address from, address to, uint256 tokenId) external{
        if(to == address(0)) {
            revert TransferToZeroAddress();
        }
        if(owners[tokenId] == address(0)) {
            revert TokenDoesNotExist();
        }
        if(owners[tokenId] != msg.sender && tokenApprovals[tokenId] != msg.sender && !operatorApprovals[owners[tokenId]][msg.sender]) {
            revert Unauthorized();
        }
        if(owners[tokenId] != from) {
            revert IncorrectFromAddress();
        }
        owners[tokenId] = to;
        balances[from] -= 1;
        balances[to] += 1;

        delete tokenApprovals[tokenId];
        emit Transfer(from, to, tokenId);
    }

    function approve(address to, uint256 tokenId) external {
        address _owner = owners[tokenId];
        if(owners[tokenId] == address(0)) {
            revert TokenDoesNotExist();
        }
        if(msg.sender != _owner && !operatorApprovals[_owner][msg.sender]) {
            revert NotOwner();
        }
        tokenApprovals[tokenId] = to;
        emit Approval(_owner, to, tokenId);
    }

    function getApproved(uint256 tokenId) external view returns (address) {
        if(owners[tokenId] == address(0)) {
            revert TokenDoesNotExist();
        }
        return tokenApprovals[tokenId];
    }

    function setApprovalForAll(address operator, bool approved) external {
        if(operator == msg.sender) {
            revert OwnerCannotBeOperator();
        }
        operatorApprovals[msg.sender][operator] = approved;
        emit ApprovalForAll(msg.sender, operator, approved);
    }
}