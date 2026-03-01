const hre = require("hardhat");
const fs = require("fs");

async function main() {
  const [deployer] = await hre.ethers.getSigners();

  const Auth = await hre.ethers.getContractFactory("AuthorizationManager");
  const auth = await Auth.deploy(deployer.address);
  await auth.waitForDeployment();

  const Vault = await hre.ethers.getContractFactory("SecureVault");
  const vault = await Vault.deploy(await auth.getAddress());
  await vault.waitForDeployment();

  const out = {
    network: await deployer.provider.getNetwork(),
    authorizationManager: await auth.getAddress(),
    secureVault: await vault.getAddress()
  };

  fs.mkdirSync("deployments", { recursive: true });
  fs.writeFileSync("deployments/addresses.json", JSON.stringify(out, null, 2));

  console.log("DEPLOYED:", out);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});