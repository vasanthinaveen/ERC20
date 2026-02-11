//SPDX-License-Identifier-MIT
pragma solidity ^0.8.0;
import {Test} from "forge-std/Test.sol";
import {ManualToken} from "../src/ManualToken.sol";
import {DeployScript} from "../script/DeployScript.s.sol";
contract ManualTokenTest is Test{
  ManualToken mt;
  DeployScript ds;
  address bob=makeAddr("Bob");
  address alice=makeAddr("Alice");
  uint256 public constant INITIAL_SUPPLY=1000;
  function setUp()public{
    ds=new DeployScript();
    mt=ds.run();
    vm.prank(msg.sender);
    mt.transfer(bob,INITIAL_SUPPLY);      
   } 
  function testBobBalance() public{
    assertEq(mt.balanceOf(bob),INITIAL_SUPPLY);
  }   
  function testAllowance() public{
    uint256 INITIAL_ALLOWANCE=1000;
    vm.prank(bob);
    mt.approve(alice,INITIAL_ALLOWANCE);
    //assertEq(mt.allowance(bob,alice),INITIAL_ALLOWANCE);
    uint256 transferAllowance=500;
    vm.prank(alice);
    mt.transferFrom(bob,alice,transferAllowance);
    assertEq(mt.balanceOf(alice),transferAllowance);
    assertEq(mt.balanceOf(bob),INITIAL_SUPPLY-transferAllowance);
  }
    
}