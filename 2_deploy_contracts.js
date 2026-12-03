const EDASVICStorageVerification = artifacts.require("EDASVICStorageVerification");

module.exports = function(deployer) {
  deployer.deploy(EDASVICStorageVerification);
};
