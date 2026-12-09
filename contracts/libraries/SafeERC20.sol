// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20Safe {
    function transfer(address to, uint256 value) external returns (bool);
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    function approve(address spender, uint256 value) external returns (bool);
}

library SafeERC20 {
    error SafeERC20FailedOperation(address token);

    function safeTransfer(IERC20Safe token, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transfer, (to, value)));
    }

    function safeTransferFrom(IERC20Safe token, address from, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transferFrom, (from, to, value)));
    }

    function safeApprove(IERC20Safe token, address spender, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.approve, (spender, value)));
    }

    function _callOptionalReturn(IERC20Safe token, bytes memory data) private {
        (bool success, bytes memory result) = address(token).call(data);

        if (!success || (result.length != 0 && !abi.decode(result, (bool)))) {
            revert SafeERC20FailedOperation(address(token));
        }
    }
}
