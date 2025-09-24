// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./CampaignContract.sol";

contract CampaignFactory {
 
    address[] public deployedCampaigns;

    event CampaignCreated(address newCampaignAddress, address owner);

    function createCampaign(
        string memory _title,
        uint _goalAmount,
        uint _durationInDays
    ) public {
        CampaignContract newCampaign = new CampaignContract(
            msg.sender,
            _title,
            _goalAmount,
            _durationInDays
        );

        deployedCampaigns.push(address(newCampaign));
        emit CampaignCreated(address(newCampaign), msg.sender);
    }

    function getDeployedCampaigns() public view returns (address[] memory) {
        return deployedCampaigns;
    }
}