import hre from "hardhat";

const main = async () => {
  const waveContractFactory = await hre.ethers.getContractFactory("WavePortal");
  const waveContract = await waveContractFactory.deploy();
  await waveContract.waitForDeployment();
  console.log("Contract deployed to:", await waveContract.getAddress());
};

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});