// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "hardhat/console.sol";

contract TypeA {
    function someFunction(address someAddress, uint256 depth) public {
        console.log("==============================");
        console.log("IN TypeA.someFunction");
        console.log("   depth      =", depth);
        console.log("   this       =", address(this));
        console.log("   msg.sender =", msg.sender);

        if (depth > 1) {
            console.log("   -> TypeA is now CALLING TypeB.someFunction with depth =", depth - 1);
            TypeB otherContract = TypeB(someAddress);
            otherContract.someFunction(someAddress, depth - 1);
        } else {
            console.log("   (depth == 1, stopping recursion here)");
        }
    }
}

contract TypeB {
    function someFunction(address someAddress, uint256 depth) public {
        console.log("==============================");
        console.log("IN TypeB.someFunction");
        console.log("   depth      =", depth);
        console.log("   this       =", address(this));
        console.log("   msg.sender =", msg.sender);

        if (depth > 1) {
            console.log("   -> TypeB is now CALLING TypeA.someFunction with depth =", depth - 1);
            TypeA otherContract = TypeA(someAddress);
            otherContract.someFunction(someAddress, depth - 1);
        } else {
            console.log("   (depth == 1, stopping recursion here)");
        }
    }
}

