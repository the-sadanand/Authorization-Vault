// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IAuthorizationManager {
    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        bytes32 authId,
        bytes calldata signature
    ) external returns (bool);
}

/**
 * @title SecureVault
 * @notice Holds funds and executes authorized withdrawals
 */
contract SecureVault {
    IAuthorizationManager public immutable authManager;

    event Deposit(address indexed from, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount, bytes32 authId);

    constructor(address authManagerAddress) {
        require(authManagerAddress != address(0), "invalid auth");
        authManager = IAuthorizationManager(authManagerAddress);
    }

    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(
        address recipient,
        uint256 amount,
        bytes32 authId,
        bytes calldata signature
    ) external {
        require(address(this).balance >= amount, "insufficient balance");

        bool ok = authManager.verifyAuthorization(
            address(this),
            recipient,
            amount,
            authId,
            signature
        );

        require(ok, "authorization failed");

        payable(recipient).transfer(amount);

        emit Withdrawal(recipient, amount, authId);
    }
}