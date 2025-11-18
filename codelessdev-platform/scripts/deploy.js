const hre = require("hardhat");

async function main() {
  console.log("🚀 Starting CodelessDev Platform Deployment...\n");

  // Get deployer account
  const [deployer] = await hre.ethers.getSigners();
  console.log("Deploying contracts with account:", deployer.address);
  console.log("Account balance:", (await deployer.getBalance()).toString(), "\n");

  // Deploy Liquidity Locker
  console.log("📦 Deploying Liquidity Locker...");
  const LiquidityLocker = await hre.ethers.getContractFactory("LiquidityLocker");
  const liquidityLocker = await LiquidityLocker.deploy();
  await liquidityLocker.deployed();
  console.log("✅ Liquidity Locker deployed to:", liquidityLocker.address, "\n");

  // Deploy Example Token (for testing)
  console.log("📦 Deploying Example Token...");
  const CodelessDevToken = await hre.ethers.getContractFactory("CodelessDevToken");
  const exampleToken = await CodelessDevToken.deploy(
    "CodelessDev Example Token",  // name
    "CDEV",                        // symbol
    hre.ethers.utils.parseEther("1000000"), // 1 million initial supply
    hre.ethers.utils.parseEther("10000000"), // 10 million max supply
    true,                          // minting enabled
    deployer.address               // owner
  );
  await exampleToken.deployed();
  console.log("✅ Example Token deployed to:", exampleToken.address, "\n");

  // Save deployment addresses
  const deploymentInfo = {
    network: hre.network.name,
    liquidityLocker: liquidityLocker.address,
    exampleToken: exampleToken.address,
    deployer: deployer.address,
    timestamp: new Date().toISOString()
  };

  console.log("📋 Deployment Summary:");
  console.log("====================");
  console.log(JSON.stringify(deploymentInfo, null, 2));
  console.log("\n💾 Save these addresses for your frontend!");

  // Verify contracts (if on mainnet/testnet with API key)
  if (hre.network.name !== "hardhat" && hre.network.name !== "localhost") {
    console.log("\n⏳ Waiting for block confirmations...");
    await liquidityLocker.deployTransaction.wait(6);
    await exampleToken.deployTransaction.wait(6);

    console.log("\n🔍 Verifying contracts on block explorer...");
    
    try {
      await hre.run("verify:verify", {
        address: liquidityLocker.address,
        constructorArguments: []
      });
      console.log("✅ Liquidity Locker verified");
    } catch (error) {
      console.log("⚠️  Liquidity Locker verification failed:", error.message);
    }

    try {
      await hre.run("verify:verify", {
        address: exampleToken.address,
        constructorArguments: [
          "CodelessDev Example Token",
          "CDEV",
          hre.ethers.utils.parseEther("1000000"),
          hre.ethers.utils.parseEther("10000000"),
          true,
          deployer.address
        ]
      });
      console.log("✅ Example Token verified");
    } catch (error) {
      console.log("⚠️  Example Token verification failed:", error.message);
    }
  }

  console.log("\n✨ Deployment Complete! ✨");
  console.log("\nNext Steps:");
  console.log("1. Update your frontend with the deployed contract addresses");
  console.log("2. Test all features on testnet");
  console.log("3. Get contracts audited before mainnet deployment");
  console.log("4. Launch your platform! 🚀\n");
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
