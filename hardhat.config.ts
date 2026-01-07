import "dotenv/config";
import "@nomicfoundation/hardhat-ethers";
import { HardhatUserConfig } from "hardhat/config";

const config: HardhatUserConfig = {
  solidity: "0.8.28",
  networks: {
    pushchainTestnet: {
      url: process.env.PUSHCHAIN_RPC_URL!,
      accounts: [process.env.PUSHCHAIN_PRIVATE_KEY!],
    },
  },
};

export default config;
