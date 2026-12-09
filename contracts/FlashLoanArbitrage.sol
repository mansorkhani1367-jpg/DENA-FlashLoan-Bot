// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/IAavePool.sol";
import "./interfaces/IPoolAddressesProvider.sol";

contract FlashLoanArbitrage {

    address public owner;
    bool public tradingEnabled;

    IPoolAddressesProvider public immutable ADDRESSES_PROVIDER;
    IAavePool public immutable POOL;

    event TradingStatusChanged(bool enabled);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address provider) {
        require(provider != address(0), "Invalid provider");

        owner = msg.sender;

        ADDRESSES_PROVIDER =
            IPoolAddressesProvider(provider);

        POOL = IAavePool(
            ADDRESSES_PROVIDER.getPool()
        );

        require(address(POOL) != address(0), "Invalid pool");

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
        returns (address, bool, address, address)
    {
        return (
            owner,
            tradingEnabled,
            address(ADDRESSES_PROVIDER),
            address(POOL)
        );
    }
}
