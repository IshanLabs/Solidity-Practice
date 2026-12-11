// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract FunctionPractice {
    uint256 total;

    function add(uint256 amt) external{
        total = total + amt;
    }
    function sub(uint256 amt) external{
        require(total >= amt,'not enough balance');
        total = total - amt;
    }
    function getTotal() external view returns(uint256){
        return total;
    }
    function isGreaterThan(uint256 value) external view returns(bool isGreater) {
        return total > value;
    }
    function double(uint256 value) public pure returns(uint256){
        return value*2;
    }
    function reset() external{
        total = 0;
    }
    function addAndGet(uint256 amt) external returns(uint256){
        total = total + amt;
        return total;
    }
}