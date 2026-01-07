// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PokerChip is ERC20, Ownable {
    constructor()
        ERC20("Poker Chip", "PCHIP")
        Ownable(msg.sender)
    {
        // при деплое сразу выдаём владельцу 1 000 000 фишек
        _mint(msg.sender, 1_000_000 * 10 ** decimals());
    }

    // владелец (ты) может печатать новые фишки
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
