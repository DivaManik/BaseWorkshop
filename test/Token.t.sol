// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test,console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

// Run 
// forge test -vvvv
// forge test --match-contract TokenTest -vvvv
contract TokenTest is Test {
    Token public token;

    address alice = makeAddr("alice");
    address bob = makeAddr("bob");

    function setUp() public {
        token = new Token();
        console.log("alice:", alice);
        console.log("bob:", bob);
    }

    function testName() public {
        assertEq(token.name(), "MYBINI");
    }

    function testSymbol() public {
        assertEq(token.symbol(), "MYBINI");
    }

    function testDecimals() public {
        assertEq(token.decimals(), 19);
    }

    function testMint() public {
        token.mint(alice,1e19);
        assertEq(token.balanceOf(alice),1e19);
    }

    function testBurn() public {
        token.mint(alice,1e19);
        token.burn(alice, 1e19);
        assertEq(token.balanceOf(alice), 0);
    }

    function testTransfer() public {
        // alice punya token 1000 MYBINI
        // bob ga punya token MYBINI
        // alice transfer $500 MYBINI ke bob

        // before transfer
      
        token.mint(alice,100e19);
        console.log("before transfer");
        console.log("Bob balance:", token.balanceOf(bob));
        console.log("Alice balance:", token.balanceOf(alice));
        vm.startPrank(alice);
        token.transfer(bob, 50e19);
        vm.stopPrank();
        // after transfer
        console.log("after transfer");
        console.log("Bob balance:", token.balanceOf(bob));
        console.log("Alice balance:", token.balanceOf(alice));

    }
}
