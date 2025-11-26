import { ethers } from "hardhat";
import * as dotenv from "dotenv";

dotenv.config();

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying contracts...");
  const balance = await ethers.provider.getBalance(deployer.address);
  console.log("Account balance:", ethers.formatEther(balance), "ETH");

  // Deploy ChatCore
  console.log("\nDeploying ChatCore...");
  const ChatCore = await ethers.getContractFactory("ChatCore");
  const chatCore = await ChatCore.deploy();
  await chatCore.waitForDeployment();
  const chatCoreAddress = await chatCore.getAddress();
  console.log("ChatCore deployed to:", chatCoreAddress);

  // Summary
  console.log("\n" + "=".repeat(60));
  console.log("Deployment Summary");
  console.log("=".repeat(60));
  console.log("ChatCore :", chatCoreAddress);
  console.log("=".repeat(60));

  // Save addresses to .env format
  console.log("\nAdd these to your .env file:");
  console.log($envVar= + chatCoreAddress);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
