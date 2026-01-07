import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("PCTestTokenModule", (m) => {
  const token = m.contract("PCTestToken");
  return { token };
});
