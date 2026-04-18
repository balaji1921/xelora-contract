pragma solidity 0.4.23;


/**
 * @title Multiownable
 * @dev The Multiownable contract has multiple owner addresses, and provides basic
 * authorization control functions. This simplifies the implementation of "user permissions".
 */
contract Multiownable {

  address[] public owners;
  mapping(address => bool) public isOwner;

  event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
  event OwnerAdded(address indexed addedOwner);
  event OwnerRemoved(address indexed removedOwner);


  /**
   * @dev The Multiownable constructor sets the original owner of the contract to the sender account.
   */
  function Multiownable() public {
    owners.push(msg.sender);
    isOwner[msg.sender] = true;
  }


  /**
   * @dev Throws if called by any account other than the owners.
   */
  modifier onlyMultiOwner() {
    require(isOwner[msg.sender], "Only owner can call this function");
    _;
  }


  /**
   * @dev Allows the current owner to add a new owner
   * @param newOwner The address to transfer ownership to.
   */
  function addOwner(address newOwner) public onlyMultiOwner {
    require(newOwner != address(0), "New owner must have a valid address");
    require(!isOwner[newOwner], "Address is already an owner");

    owners.push(newOwner);
    isOwner[newOwner] = true;

    emit OwnerAdded(newOwner);
  }


  /**
   * @dev Allows the current owner to remove an owner
   * @param ownerAddress The address to remove from owners.
   */
  function removeOwner(address ownerAddress) public onlyMultiOwner {
    require(isOwner[ownerAddress], "Address is not an owner");
    require(owners.length > 1, "Cannot remove the last owner");

    isOwner[ownerAddress] = false;

    // Remove from owners array
    for (uint i = 0; i < owners.length; i++) {
      if (owners[i] == ownerAddress) {
        owners[i] = owners[owners.length - 1];
        owners.length--;
        break;
      }
    }

    emit OwnerRemoved(ownerAddress);
  }


  /**
   * @dev Returns the list of all owners
   */
  function getOwners() public view returns(address[]) {
    return owners;
  }


  /**
   * @dev Returns the count of all owners
   */
  function getOwnerCount() public view returns(uint) {
    return owners.length;
  }

}
