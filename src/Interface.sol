// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity 0.8.18;

interface IERC20{
    function transfer(address to, uint256 amount) external returns(bool);
    function balanceOf(address user) external view returns(uint256);
}

contract TokenHandler{
    function sendToken(address token, address to, uint256 amount) external{
        IERC20(token).transfer(to, amount);
    }
    function getBalance(address token, address user) external view returns(uint256){
        return IERC20(token).balanceOf(user);
    }
}