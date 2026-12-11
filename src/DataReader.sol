// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

interface IDataStore{
    function setValue(uint256 _number) external;
    function getValue() external view returns(uint256);
}

contract DataReader{
    IDataStore public dataStore;

    constructor(address _dataStoreAddress){
        dataStore = IDataStore(_dataStoreAddress);
    }

    function readValue() public view returns(uint256){
        return dataStore.getValue();
    }
}