// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract DataEncoder{
    function encode(uint256 amount, address user) public pure returns (bytes memory){
        return abi.encode(amount, user);
    }
    function decode(bytes calldata data) public pure returns (uint256 amount, address user){
        (amount,user) = abi.decode(data, (uint256, address));
    }
    function encodeAndDecode(uint256 amount, address user) public pure returns(uint256 _amount, address _user){
        bytes memory data = abi.encode(amount, user);
        (_amount,_user) = abi.decode(data,(uint256,address));
    }
}

contract Packed {
    function hashNormal(string memory a, string memory b) external pure returns(bytes32) {
        return keccak256(abi.encode(a, b));
    }

    function hashPacked(string memory a, string memory b) external pure returns(bytes32) {
        return keccak256(abi.encodePacked(a, b));
    }
}

contract CallDataEncoder{
    function usingSelector(address user, uint256 amount) external pure returns(bytes memory){
        return abi.encodeWithSelector(bytes4(keccak256("transfer(address,uint256)")), user, amount);
    }
    function usingSignature(address user, uint256 amount) external pure returns(bytes memory){
        return abi.encodeWithSignature("transfer(address,uint256)", user, amount);
    }
}