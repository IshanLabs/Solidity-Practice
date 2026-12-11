// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract ArrayPractice {
    uint256[] public numbers;

    function add(uint256 value) external {
        numbers.push(value);
    }

    function remove(uint256 index) external {
        require(index < numbers.length, "Index out of bounds");
        numbers[index] = numbers[numbers.length - 1];
        numbers.pop();
    }

    function getLength() external view returns (uint256) {
        return numbers.length;
    }
}