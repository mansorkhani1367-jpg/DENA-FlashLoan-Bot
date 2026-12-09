// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FlashLoanArbitrage {

    address public owner;
    bool public tradingEnabled;

    event TradingStatusChanged(bool enabled);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        tradingEnabled = false;
    }

    function setTradingEnabled(bool enabled)
        external
        onlyOwner
    {
        tradingEnabled = enabled;
        emit TradingStatusChanged(enabled);
    }

    function getContractStatus()
        external
        view
        returns (address, bool)
    {
        return (owner, tradingEnabled);
    }
}
