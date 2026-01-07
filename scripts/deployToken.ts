import type { HardhatRuntimeEnvironment } from "hardhat/types";

export default async function (hre: HardhatRuntimeEnvironment) {
  console.log("🚀 Deploy started...");

  const Token = await hre.ethers.getContractFactory("PCTestToken");
  const token = await Token.deploy();

  await token.waitForDeployment();

  console.log("✅ PCTestToken deployed at:", await token.getAddress());
}
