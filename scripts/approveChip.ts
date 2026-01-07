import type { HardhatRuntimeEnvironment } from "hardhat/types";

export default async function (hre: HardhatRuntimeEnvironment) {
  const CHIP = "0x481bE9bfB2A4877d3D9cDF2F157082037bfe3bD0"; // PCHIP
  const TABLE = "0x447Cf65D52800Ac658fB37f6Bca017F06d2158EE"; // PokerTable

  const chip = await hre.ethers.getContractAt("PokerChip", CHIP);

  const amount = 1000n * 10n ** 18n;

  console.log("Approving PCHIP...");
  const tx = await chip.approve(TABLE, amount);
  await tx.wait();

  console.log("✅ Approve successful");
}
