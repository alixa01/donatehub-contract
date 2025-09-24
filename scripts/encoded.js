// scripts/encoded.js  (CommonJS)
const { ethers } = require("ethers");

const coder = new ethers.AbiCoder();

const owner = "0xa913FC72FA3486C8565ffc6C6f52F2DdA1c90977";
const title = "Bantu Petani Lokal Meningkatkan Produksi Pangan Bantu Anakaa";
const goalAmountWei = 10013525148069581050n;
const durationDays = 61n;

const encoded = coder.encode(
  ["address", "string", "uint256", "uint256"],
  [owner, title, goalAmountWei, durationDays]
);

console.log(encoded.slice(2)); // tanpa "0x"
