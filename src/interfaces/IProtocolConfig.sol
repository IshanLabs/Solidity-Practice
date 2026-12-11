
// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

interface IProtocolConfig {
    function owner() external view returns(address);
    function paused() external view returns(bool);
    function withdrawalFeeBps() external view returns(uint256);
}
