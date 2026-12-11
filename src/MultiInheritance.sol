// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract A{
    function getValue() public pure virtual returns(uint256) {
        return 100;
    }
}

contract B{
    function getValue() public pure virtual returns(uint256) {
        return 200;
    }
}

contract C is A, B{
    function getValue() public pure override(A, B) returns(uint256) {
        return 500;
    }
}