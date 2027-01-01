// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Deliberately vulnerable teaching example. Never use with real funds.
contract SignatureReplayLab {
    address public immutable signer;

    constructor(address trustedSigner) {
        require(trustedSigner != address(0), "zero signer");
        signer = trustedSigner;
    }

    function claim(uint256 amount, bytes calldata signature) external {
        // Vulnerability: the signed message has no nonce or chain/domain separation.
        bytes32 digest = keccak256(abi.encodePacked(address(this), msg.sender, amount));
        bytes32 ethSignedDigest = keccak256(
            abi.encodePacked("\x19Ethereum Signed Message:\n32", digest)
        );
        require(ecrecover(ethSignedDigest, _v(signature), _r(signature), _s(signature)) == signer, "bad signature");

        (bool sent,) = payable(msg.sender).call{value: amount}("");
        require(sent, "transfer failed");
    }

    function _v(bytes calldata signature) private pure returns (uint8 v) {
        require(signature.length == 65, "bad signature length");
        assembly { v := byte(0, calldataload(add(signature.offset, 64))) }
    }

    function _r(bytes calldata signature) private pure returns (bytes32 r) {
        require(signature.length == 65, "bad signature length");
        assembly { r := calldataload(signature.offset) }
    }

    function _s(bytes calldata signature) private pure returns (bytes32 s) {
        require(signature.length == 65, "bad signature length");
        assembly { s := calldataload(add(signature.offset, 32)) }
    }

    receive() external payable {}
}
