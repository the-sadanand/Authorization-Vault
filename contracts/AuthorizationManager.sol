// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

/**
 * @title AuthorizationManager
 * @notice Validates off-chain withdrawal permissions and enforces single use
 */
contract AuthorizationManager is Ownable {
    using ECDSA for bytes32;

    address public authorizedSigner;
    mapping(bytes32 => bool) public consumed;

    event AuthorizationConsumed(
        bytes32 indexed authId,
        address indexed vault,
        address indexed recipient,
        uint256 amount
    );

    constructor(address signer) {
        require(signer != address(0), "invalid signer");
        authorizedSigner = signer;
    }

    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        bytes32 authId,
        bytes calldata signature
    ) external returns (bool) {
        require(!consumed[authId], "authorization used");

        bytes32 messageHash = keccak256(
            abi.encodePacked(
                block.chainid,
                vault,
                recipient,
                amount,
                authId
            )
        );

        bytes32 ethSigned = messageHash.toEthSignedMessageHash();
        address recovered = ethSigned.recover(signature);

        require(recovered == authorizedSigner, "invalid signature");

        consumed[authId] = true;

        emit AuthorizationConsumed(authId, vault, recipient, amount);

        return true;
    }
}