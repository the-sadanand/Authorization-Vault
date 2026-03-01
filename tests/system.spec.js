import { expect } from "chai";
import hre from "hardhat";

describe("Authorization Vault System", function () {
  let authManager;
  let secureVault;
  let deployer;
  let user;
  
  beforeEach(async function () {
    [deployer, user] = await hre.viem.getWalletClients();
    
    // Deploy AuthorizationManager
    authManager = await hre.viem.deployContract(
      "AuthorizationManager",
      [deployer.account.address]
    );
    
    // Deploy SecureVault
    secureVault = await hre.viem.deployContract(
      "SecureVault",
      [authManager.address]
    );
  });
  
  describe("Deployment", function () {
    it("should set the correct authorized signer", async function () {
      const signer = await authManager.read.authorizedSigner();
      expect(signer.toLowerCase()).to.equal(deployer.account.address.toLowerCase());
    });
    
    it("should set the correct auth manager in vault", async function () {
      const manager = await secureVault.read.authManager();
      expect(manager.toLowerCase()).to.equal(authManager.address.toLowerCase());
    });
  });
  
  describe("Deposits", function () {
    it("should accept ETH deposits", async function () {
      const amount = 1000000000000000000n; // 1 ETH
      
      // Send transaction
      const hash = await user.sendTransaction({
        to: secureVault.address,
        value: amount
      });
      
      // Wait for transaction
      await hre.viem.getPublicClient().waitForTransactionReceipt({ hash });
      
      // Check balance
      const balance = await secureVault.read.balances([user.account.address]);
      expect(balance).to.equal(amount);
      
      const total = await secureVault.read.totalDeposits();
      expect(total).to.equal(amount);
    });
  });
});