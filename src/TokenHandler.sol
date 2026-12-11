// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

interface IERC20 {
    function transfer(address to, uint256 amount) external returns(bool);
}

contract TokenHandler {
    function sendToken(address token, address to, uint256 amount) external {
        (bool success, bytes memory data) = token.call(
            abi.encodeWithSelector(IERC20.transfer.selector, to, amount)
        );

        require(success, "External call failed");

        bool transferred = abi.decode(data, (bool));
        require(transferred, "Transfer failed");
    }
}