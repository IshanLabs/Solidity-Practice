// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;
import {Wallet} from './Wallet.sol';
import {Clones} from "../lib/openzeppelin-contracts/contracts/proxy/Clones.sol";

contract WalletFactory {
    address public immutable walletImplementation;

    event WalletCreated(address indexed owner, address wallet);

    constructor() {
        walletImplementation = address(new Wallet());
    }

    function createWallet() external returns (address) {
        address clone = Clones.clone(walletImplementation);
        
        Wallet(payable(clone)).initialize(msg.sender);

        emit WalletCreated(msg.sender, clone);
        return clone;
    }
}