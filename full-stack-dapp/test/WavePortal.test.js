import { expect } from "chai";
import { ethers } from "hardhat";

describe("WavePortal", function () {
  let wavePortal;
  let wavePortalFactory;

  beforeEach(async function () {
    wavePortalFactory = await ethers.getContractFactory("WavePortal");
    wavePortal = await wavePortalFactory.deploy();
    await wavePortal.waitForDeployment();
  });

  describe("Deployment", function () {
    it("Should set the totalWaves to zero", async function () {
      expect(await wavePortal.getTotalWaves()).to.equal(0);
    });
  });

  describe("Waves", function () {
    it("Should increment totalWaves when waving", async function () {
      const initialWaves = await wavePortal.getTotalWaves();
      await wavePortal.wave("Hello World!");
      expect(await wavePortal.getTotalWaves()).to.equal(initialWaves + 1);
    });

    it("Should store wave details correctly", async function () {
      const tx = await wavePortal.wave("Hello");
const receipt = await tx.wait();
      const blockNumber = receipt.blockNumber;  // Approximate

      const allWaves = await wavePortal.getAllWaves();
      expect(allWaves.length).to.equal(1);
      expect(allWaves[0].waver).to.equal(await ethers.getSigners()[0].address);
      expect(allWaves[0].message).to.equal("Hello");
      // Timestamp approx check
expect(allWaves[0].timestamp.toNumber()).to.be.gt(0);
    });

    it("Should return all waves", async function () {
      expect(await wavePortal.getAllWaves()).to.be.an("array");
    });
  });
});
