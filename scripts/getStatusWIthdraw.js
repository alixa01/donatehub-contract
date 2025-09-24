const { ethers } = require("hardhat");

async function main() {
  const contractAddress = "0xCDf1122EAb8e1776F28f096f540CBd58d4287109";

  const CampaignContract = await ethers.getContractFactory("CampaignContract");
  const contract = CampaignContract.attach(contractAddress);

  const filter = contract.filters.Withdrawn();

  const events = await contract.queryFilter(filter);

  if (events.length === 0) {
    console.log("Belum ada event Withdrawn");
  } else {
    console.log(`Ditemukan ${events.length} event Withdrawn:`);
    events.forEach((event, i) => {
      console.log(`Event #${i + 1}`);
      console.log("To:", event.args.to);
      console.log("Amount (wei):", event.args.amount.toString());
      console.log("Tx Hash:", event.transactionHash);
    });
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
