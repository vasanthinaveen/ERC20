//SPDX-LICENSE-Identifier: MIT
pragma solidity ^0.8.0; 
import {ManualToken} from "../src/ManualToken.sol";
import {Script} from "forge-std/Script.sol";
contract DeployScript is Script
{
uint256 public constant INITIAL_SUPPLY = 1000;
function run() external returns(ManualToken){
  vm.startBroadcast();
  ManualToken mt=new ManualToken(INITIAL_SUPPLY);
  vm.stopBroadcast();
  return mt;
}
}
