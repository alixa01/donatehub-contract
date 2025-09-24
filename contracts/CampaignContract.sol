// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CampaignContract {
    address public owner;
    string public title;
    uint public goalAmount;
    uint public deadline;
    uint public totalRaised;

    mapping(address => uint) public contributions;

    struct Donation {
        uint amount;
        uint timestamp;
    }

    mapping(address => Donation[]) public donationHistory;

    event Donated(address indexed donor, uint amount);
    event Withdrawn(address indexed to, uint amount);

    constructor(
        address _owner,
        string memory _title,
        uint _goalAmount,
        uint _durationInDays
    ) {
        owner = _owner;
        title = _title;
        goalAmount = _goalAmount;
        deadline = block.timestamp + (_durationInDays * 1 days);
    }

    function contribute() public payable {
        require(block.timestamp < deadline, "Campaign has ended");
        require(msg.value > 0, "Donation must be greater than 0");

        contributions[msg.sender] += msg.value;
        totalRaised += msg.value;

        donationHistory[msg.sender].push(Donation({
            amount: msg.value,
            timestamp: block.timestamp
        }));

        emit Donated(msg.sender, msg.value);
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(block.timestamp >= deadline || totalRaised >= goalAmount, "Campaign not ended or goal not reached");

        (bool success, ) = owner.call{value: address(this).balance}("");
        require(success, "Transfer failed.");

        emit Withdrawn(owner, address(this).balance);
    }

    function getDonationCount(address donor) public view returns (uint) {
        return donationHistory[donor].length;
    }

    function getDonationByIndex(address donor, uint index) public view returns (uint amount, uint timestamp) {
        require(index < donationHistory[donor].length, "Invalid index");
        Donation memory donation = donationHistory[donor][index];
        return (donation.amount, donation.timestamp);
    }

    function getSummary() public view returns (
        address,
        string memory,
        uint,
        uint,
        uint
    ) {
        return (
            owner,
            title,
            goalAmount,
            deadline,
            totalRaised
        );
    }
}
