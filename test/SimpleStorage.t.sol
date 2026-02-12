// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage public simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
        simpleStorage.setNumber(0);
    }

    function test_Increment() public {
        simpleStorage.setNumber(10);
        
        assertEq(simpleStorage.getNumber(), 10);
    }

    function testFuzz_SetNumber(uint256 x) public {
        simpleStorage.setNumber(x);
        
        assertEq(simpleStorage.getNumber(), x);
    }

    function test_EventEmitted() public {
      vm.expectEmit(true, false, false, true);

      emit SimpleStorage.StoredNumber(address(this), 42);
      simpleStorage.setNumber(42);
    }
}
