import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("PokerTableModule", (m) => {
  const CHIP = "0x481bE9bfB2A4877d3D9cDF2F157082037bfe3bD0"; // адрес PCHIP

  const minBuyIn = m.getParameter(
    "minBuyIn",
    100n * 10n ** 18n      // 100 PCHIP
  );

  const maxBuyIn = m.getParameter(
    "maxBuyIn",
    10_000n * 10n ** 18n  // 10 000 PCHIP
  );

  const table = m.contract("PokerTable", [
    CHIP,
    minBuyIn,
    maxBuyIn,
  ]);

  return { table };
});
