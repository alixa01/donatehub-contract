const hre = require("hardhat");
const { ethers } = hre;

async function main() {
  const campaignAddress = "0x03827AdC8fC4393300e0CE10F4f896766df8D66a";

  const Campaign = await ethers.getContractFactory("CampaignContract");

  const campaign = Campaign.attach(campaignAddress);

  // getSummary() campaignContract
  const summary = await campaign.getSummary();

  console.log("Campaign Summary:", summary);
}

main()
  .then(() => process.exit(0))
  .catch(console.error);
