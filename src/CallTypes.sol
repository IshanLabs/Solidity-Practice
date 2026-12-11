// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract StorageContract{
    uint256 public number;

    function setNumber(uint256 _number) external {
        number = _number;
    }

    function getNumber() external view returns(uint256){
        return number;
    }
}

contract StorageReader{
    uint256 public number;

    function call(address _storageContractAddress) external {
        (bool success,) = _storageContractAddress.call(abi.encodeWithSignature("setNumber(uint256)", 42));
        require(success, "Call failed");
    }
    function staticCall(address _storageContractAddress) external {
        (bool success, bytes memory data) = _storageContractAddress.staticcall(abi.encodeWithSignature("getNumber()"));
        require(success, "Static call failed");
        number = abi.decode(data, (uint256));
    }
    function delegateCall(address _storageContractAddress) external {
        (bool success,) = _storageContractAddress.delegatecall(abi.encodeWithSignature("setNumber(uint256)", 42));
        require(success, "Delegate call failed");
    }
}