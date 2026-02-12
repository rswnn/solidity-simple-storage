// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract SimpleStorage {
  mapping (address => uint) private numbers;

  event StoredNumber(address indexed user, uint number);

  function setNumber(uint newNumber) public {
    numbers[msg.sender] = newNumber;
    emit StoredNumber(msg.sender, newNumber);
  }

  function getNumber() public view returns (uint) {
    return numbers[msg.sender];
  }
}