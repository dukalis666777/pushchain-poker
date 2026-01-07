import { ethers } from "hardhat";

async function main() {
  console.log("🚀 Deploy started (ethers)");

  const CHIP = "0x481bE9bfB2A4877d3D9cDF2F157082037bfe3bD0";

  const minBuyIn = ethers.parseEther("100");
  const maxBuyIn = ethers.parseEther("10000");

  const PokerTable = await ethers.getContractFactory("PokerTable");
  const table = await PokerTable.deploy(CHIP, minBuyIn, maxBuyIn);

  await table.waitForDeployment();

  const address = await table.getAddress();
  console.log("✅ PokerTable deployed at:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
