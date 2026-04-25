// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentRecord {
    string public name;
    uint public age;

    // Event to log updates to the blockchain
    event RecordUpdated(string name, uint age);

    // Function to set student details
    function setRecord(string memory _name, uint _age) public {
        name = _name;
        age = _age;
        
        // Triggering the event
        emit RecordUpdated(_name, _age);
    }

    // Function to get student details
    function getRecord() public view returns (string memory, uint) {
        return (name, age);
    }
}