// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingSystem {
    // Hashmap to store votes per candidate
    mapping(string => uint) public votes;
    
    // Hashmap to track who has already voted (prevents double voting)
    mapping(address => bool) public hasVoted;
    
    // Total votes counter
    uint public totalVotes;
    
    // Event to log when a vote is cast
    event Voted(address voter, string candidate);
    
    // Function to cast a vote
    function vote(string memory _candidate) public {
        // Require that the sender hasn't voted yet
        require(!hasVoted[msg.sender], "You have already voted!");
        
        votes[_candidate] += 1;
        hasVoted[msg.sender] = true;
        totalVotes += 1;
        
        emit Voted(msg.sender, _candidate);
    }
    
    // Function to get votes for a specific candidate
    function getVotes(string memory _candidate) public view returns (uint) {
        return votes[_candidate];
    }
    
    // Function to get the total number of votes cast
    function getTotalVotes() public view returns (uint) {
        return totalVotes;
    }
}