// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ArrayExample {
    // Declaring a dynamic array
    uint[] public data;

    // Function to add a value to the array
    function addElement(uint _value) public {
        data.push(_value);
    }

    // Function to get the current length of the array
    function getLength() public view returns (uint) {
        return data.length;
    }

    // Function to return the entire array
    function getAllElements() public view returns (uint[] memory) {
        return data;
    }
}