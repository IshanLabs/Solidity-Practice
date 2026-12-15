
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BankProxy {
    bytes32 private constant IMPLEMENTATION_SLOT =
        bytes32(uint256(keccak256("eip1967.proxy.implementation")) - 1);

    address public admin;

    error NotAdmin();
    error InvalidImplementation();
    error DelegateCallFailed(bytes data);

    constructor(address implementation) {
        if (implementation.code.length == 0) revert InvalidImplementation();

        admin = msg.sender;
        _setImplementation(implementation);
    }

    modifier onlyAdmin() {
        if (msg.sender != admin) revert NotAdmin();
        _;
    }

    function upgradeTo(address newImplementation) external onlyAdmin {
        if (newImplementation.code.length == 0) revert InvalidImplementation();
        _setImplementation(newImplementation);
    }

    function _setImplementation(address newImplementation) private {
        bytes32 slot = IMPLEMENTATION_SLOT;

        assembly {
            sstore(slot, newImplementation)
        }
    }

    function _delegate() private {
        bytes32 slot = IMPLEMENTATION_SLOT;
        address implementation;

        assembly {
            implementation := sload(slot)
        }

        assembly {
            calldatacopy(0, 0, calldatasize())

            let result := delegatecall(
                gas(),
                implementation,
                0,
                calldatasize(),
                0,
                0
            )

            returndatacopy(0, 0, returndatasize())

            switch result
            case 0 {
                revert(0, returndatasize())
            }
            default {
                return(0, returndatasize())
            }
        }
    }

    fallback() external payable {
        _delegate();
    }

    receive() external payable {
        _delegate();
    }
}
