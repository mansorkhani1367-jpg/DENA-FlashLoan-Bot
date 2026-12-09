// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/FlashLoanReceiver.sol";

contract FlashLoanReceiverTest is Test {
    function testZeroProviderReverts() public {
        vm.expectRevert("Invalid provider");
        new FlashLoanReceiver(address(0));
    }
}
