import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("PokerChipModule", (m) => {
  const pokerChip = m.contract("PokerChip");
  return { pokerChip };
});
