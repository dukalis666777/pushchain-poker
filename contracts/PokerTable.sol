// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @notice Состояния игры (архитектура раздачи)
enum GameState {
    WaitingForPlayers,
    PreFlop,
    Flop,
    Turn,
    River,
    Showdown
}

contract PokerTable is Ownable {
    IERC20 public chip;

    uint256 public minBuyIn;
    uint256 public maxBuyIn;

    GameState public gameState;
    address[] public players;

    mapping(address => uint256) public balances;

    event BuyIn(address indexed player, uint256 amount);
    event CashOut(address indexed player, uint256 amount);
    event Payout(address indexed player, uint256 amount);
    event HandStarted();

    constructor(
        address chipAddress,
        uint256 _minBuyIn,
        uint256 _maxBuyIn
    ) Ownable(msg.sender) {
        chip = IERC20(chipAddress);
        minBuyIn = _minBuyIn;
        maxBuyIn = _maxBuyIn;
        gameState = GameState.WaitingForPlayers;
    }

    // =========================
    // PLAYER ACTIONS
    // =========================

    /// @notice Игрок заходит за стол
    function buyIn(uint256 amount) external {
        require(gameState == GameState.WaitingForPlayers, "Hand in progress");
        require(amount >= minBuyIn, "Too small");
        require(amount <= maxBuyIn, "Too large");

        if (balances[msg.sender] == 0) {
            players.push(msg.sender);
        }

        chip.transferFrom(msg.sender, address(this), amount);
        balances[msg.sender] += amount;

        emit BuyIn(msg.sender, amount);
    }

    /// @notice Игрок выходит со стола
    function cashOut(uint256 amount) external {
        require(gameState == GameState.WaitingForPlayers, "Hand in progress");
        require(balances[msg.sender] >= amount, "Not enough");

        balances[msg.sender] -= amount;
        chip.transfer(msg.sender, amount);

        emit CashOut(msg.sender, amount);
    }

    // =========================
    // GAME FLOW (SERVER / OWNER)
    // =========================

    /// @notice Начать раздачу (сервер / дилер)
    function startHand() external onlyOwner {
        require(gameState == GameState.WaitingForPlayers, "Hand already started");
        require(players.length >= 2, "Not enough players");

        gameState = GameState.PreFlop;
        emit HandStarted();
    }

    /// @notice Выплата победителю (сервер)
    function payout(address player, uint256 amount) external onlyOwner {
        require(chip.balanceOf(address(this)) >= amount, "Table empty");

        balances[player] += amount;
        emit Payout(player, amount);
    }

    // =========================
    // EMERGENCY
    // =========================

    /// @notice Забрать указанное количество фишек
    function rescueChips(uint256 amount) external onlyOwner {
        chip.transfer(msg.sender, amount);
    }

    /// @notice Забрать ВСЕ фишки
    function rescueAllChips() external onlyOwner {
        uint256 balance = chip.balanceOf(address(this));
        chip.transfer(msg.sender, balance);
    }

    // =========================
    // VIEW HELPERS
    // =========================

    function getPlayers() external view returns (address[] memory) {
        return players;
    }
}
