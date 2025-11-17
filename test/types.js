const { expect } = require("chai");

describe("Msg.sender clarification", function () {
  it("demonstreaza exact cine e msg.sender la fiecare depth", async function () {
    const [deployer] = await ethers.getSigners();

    const TypeAFactory = await ethers.getContractFactory("TypeA");
    const typeA = await TypeAFactory.deploy();
    await typeA.waitForDeployment();
    const addressA = await typeA.getAddress();

    const TypeBFactory = await ethers.getContractFactory("TypeB");
    const typeB = await TypeBFactory.deploy();
    await typeB.waitForDeployment();
    const addressB = await typeB.getAddress();

    console.log("============ ADDRESSES ============");
    console.log("EOA (deployer) =", deployer.address);
    console.log("TypeA addressA =", addressA);
    console.log("TypeB addressB =", addressB);
    console.log("===================================");

    // Analogie cu examenul:
    // EOA -> TypeB(addressB).someFunction(addressA)
    //
    // Aici mai adăugăm doar parametrul depth = 4:
    // EOA -> TypeB.someFunction(addressA, 4)
    await typeB.connect(deployer).someFunction(addressA, 4);
  });
});

