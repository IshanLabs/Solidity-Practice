// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract DataLocations{
    uint256[] numbers;

    function addNumber(uint256 n) external {
        numbers.push(n);
    }

    function updateNumber(uint256 index, uint256 value) external {
        numbers[index] = value;
    }

    function getNumbers() external view returns(uint256[] memory) {
        return numbers;
    }

    function sumNumbers(uint256[] calldata values) external pure returns(uint256 n){
        for(uint256 i = 0; i < values.length; i++){
            n += values[i];
        }
        return n;
    }
    function changeCopy(uint256 index, uint256 value) external view returns(uint256[] memory){
        uint256[] memory temp = numbers;
        temp[index] = value;
        return temp;
    }
}