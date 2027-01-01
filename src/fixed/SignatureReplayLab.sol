// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

/// @notice Corrected example uses a typed domain and consumes each signer nonce once.
contract SignatureReplayLab is EIP712 {
    using ECDSA for bytes32;

    address public immutable signer;
    mapping(address => uint256) public nonces;

    bytes32 private constant CLAIM_TYPEHASH =
        keccak256("Claim(address recipient,uint256 amount,uint256 nonce)");

    constructor(address trustedSigner) EIP712("EtherShieldSignatureLab", "1") {
        require(trustedSigner != address(0), "zero signer");
        signer = trustedSigner;
    }

    function claim(uint256 amount, bytes calldata signature) external {
        uint256 nonce = nonces[msg.sender];
        bytes32 structHash = keccak256(abi.encode(CLAIM_TYPEHASH, msg.sender, amount, nonce));
        address recovered = _hashTypedDataV4(structHash).recover(signature);
        require(recovered == signer, "bad signature");

        nonces[msg.sender] = nonce + 1;
        (bool sent,) = payable(msg.sender).call{value: amount}("");
        require(sent, "transfer failed");
    }

    receive() external payable {}
}
