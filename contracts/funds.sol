// SPDX-License-Identifier: MIT
pragma solidity >=0.4.22 <0.8.0;

contract Funds {
    // Define a struct to represent a fund transfer
    struct FundTransfer {
        address sender;
        address receiver;
        uint amount;
    }

    // Array to store fund transfers
    FundTransfer[] private fundTransfers;

    // Function to create a new fund transfer
    function createFund(address sender, address receiver, uint amount) public {
        // Create a new FundTransfer struct and add it to the array
        fundTransfers.push(FundTransfer({
            sender: sender,
            receiver: receiver,
            amount: amount
        }));
    }

    // Function to view all fund transfers
    function viewFunds() public view returns(FundTransfer[] memory) {
        return fundTransfers;
    }
}
