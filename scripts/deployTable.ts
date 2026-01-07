import type { HardhatRuntimeEnvironment } from "hardhat/types";

export default async function (hre: HardhatRuntimeEnvironment) {
  console.log("♠ Deploy PokerTable started...");

  // Адрес токена PCHIP (ERC20)
  const CHIP_TOKEN = "0x481bE9bfB2A4877d3D9cDF2F157082037bfe3bD0";

  const PokerTable = await hre.ethers.getContractFactory("PokerTable");
  const table = await PokerTable.deploy(CHIP_TOKEN);

  await table.waitForDeployment();

  console.log("✅ PokerTable deployed at:", await table.getAddress());
}
