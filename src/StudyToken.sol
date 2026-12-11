// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract StudyToken {
    error TransferToZeroAddress();
    error InsufficientBalance();
    error InsufficientAllowance();
    error ApproveToZeroAddress();
    error MintToZeroAddress();
    error NotOwner();

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    string public name = "Study Token";
    string public symbol = "STK";
    uint8 public decimals = 18;

    uint256 private _totalSupply;
    address public owner;

    mapping(address => uint256) private balances;
    mapping(address => mapping(address => uint256)) private allowances;

    constructor(uint256 initialSupply) {
        owner = msg.sender;
        _totalSupply = initialSupply;
        balances[msg.sender] = initialSupply;
        emit Transfer(address(0), msg.sender, initialSupply);
    }

    modifier onlyOwner() {
        if (msg.sender != owner) {
            revert NotOwner();
        }
        _;
    }

    function mint(address to, uint256 amount) external onlyOwner {
        if(address(0) == to){
            revert MintToZeroAddress();
        }
        _totalSupply += amount;
        balances[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    function burn(uint256 amount) external{
        if(amount > balances[msg.sender]){
            revert InsufficientBalance();
        }
        _totalSupply -= amount;
        balances[msg.sender] -= amount;
        emit Transfer(msg.sender, address(0), amount);
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        if(to == address(0)) {
            revert TransferToZeroAddress();
        }
        if(amount > balances[msg.sender]) {
            revert InsufficientBalance();
        }
        balances[msg.sender] -= amount;
        balances[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        if(spender == address(0)) {
            revert ApproveToZeroAddress();
        }
        allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    function allowance(address _owner, address spender) external view returns (uint256) {
        return allowances[_owner][spender];
    }

    function transferFrom(address from, address to, uint256 amount) external returns(bool){
        if (to == address(0)) {
            revert TransferToZeroAddress();
        }
        if (amount > balances[from]) {
            revert InsufficientBalance();
        }
        if (amount > allowances[from][msg.sender]) {
            revert InsufficientAllowance();
        }
        balances[from] -= amount;
        allowances[from][msg.sender] -= amount;
        balances[to] += amount;
        emit Transfer(from, to, amount);
        return true;
    }

    function totalSupply() external view returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address account) external view returns (uint256) {
        return balances[account];
    }
}