// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IDexRouter {

    function getAmountsOut(
        uint256 amountIn,
        address[] calldata path
    )
        external
        view
        returns (uint256[] memory amounts);

    function swapExactTokensForTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    )
        external
        returns (uint256[] memory amounts);

    function factory()
        external
        view
        returns (address);

    function WETH()
        external
        view
        returns (address);
}
