// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract WavePortal {
    uint totalWaves;

    struct Wave {
        address waver;
        string message;
        uint timestamp;
    }

    Wave[] waves;

    function wave(string memory _message) public {
        totalWaves++;
        waves.push(Wave(msg.sender, _message, block.timestamp));
    }

    function getAllWaves() public view returns (Wave[] memory) {
        return waves;
    }

    function getTotalWaves() public view returns (uint) {
        return totalWaves;
    }
}