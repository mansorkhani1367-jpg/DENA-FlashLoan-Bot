// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/IAavePool.sol";
import "./interfaces/IPoolAddressesProvider.sol";
import "./interfaces/IERC20.sol";

contract FlashLoanReceiver is IFlashLoanSimpleReceiver {

    address public immutable owner;
    IPoolAddressesProvider public immutable ADDRESSES_PROVIDER;
    IAavePool public immutable POOL;

    bool private loanActive;

    event FlashLoanRequested(
        address indexed asset,
        uint256 amount
    );

    event FlashLoanCompleted(
        address indexed asset,
        uint256 amount,
        uint256 premium
    );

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
    }

    function requestFlashLoan(
        address asset,
        uint256 amount
    ) external onlyOwner {
        require(!loanActive, "Loan active");
        require(asset != address(0), "Invalid asset");
        require(amount > 0, "Invalid amount");

        loanActive = true;

        emit FlashLoanRequested(asset, amount);

        POOL.flashLoanSimple(
            address(this),
            asset,
            amount,
            bytes(""),
            0
        );

        loanActive = false;
    }

    function executeOperation(
        address asset,
        uint256 amount,
        uint256 premium,
        address initiator,
        bytes calldata
    ) external override returns (bool) {
        require(msg.sender == address(POOL), "Unauthorized pool");
        require(initiator == address(this), "Invalid initiator");
        require(loanActive, "No active loan");

        uint256 repayment = amount + premium;

        require(
            IERC20(asset).balanceOf(address(this)) >= repayment,
            "Insufficient repayment balance"
        );

        require(
            IERC20(asset).approve(address(POOL), repayment),
            "Approval failed"
        );

        emit FlashLoanCompleted(asset, amount, premium);

        return true;
    }
}
