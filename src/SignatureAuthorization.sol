// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract SignatureAuthorization{
    error NotOwner();
    error InvalidNonce();
    error SignatureExpired();
    error InvalidSignature();
    error TransactionFailed();

    address public owner;
    mapping(address => uint256) public nonces;

    constructor(){
        owner = msg.sender;
    }

    function withdrawWithSignature(uint256 amount, uint256 nonce, uint256 deadline, uint8 v, bytes32 r, bytes32 s, address payable recipient) external{
        bytes32 messageHash = keccak256(abi.encode(amount, nonce, deadline, address(this), recipient, block.chainid));
        bytes32 ethSignedMessageHash = keccak256(
            abi.encodePacked("\x19Ethereum Signed Message:\n32", messageHash)
        );
        address signer = ecrecover(ethSignedMessageHash,v,r,s);
        
        if(recipient == address(0)){
            revert InvalidSignature();
        }
        if(signer != owner){
            revert NotOwner();
        }
        if(nonce != nonces[signer]){
            revert InvalidNonce();
        }
        if(block.timestamp > deadline){
            revert SignatureExpired();
        }
        
        nonces[signer]++;
        (bool success, ) = recipient.call{value:amount}("");
        if(!success){
            revert TransactionFailed();
        }
    }

    receive() external payable {}
}