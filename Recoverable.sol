pragma solidity 0.4.23;

import "../zeppelin/contracts/ownership/CanReclaimToken.sol";
import "./Multiownable.sol";


/**
 * @title Recoverable ensures ether and ERC20 tokens can be claimed by the
 * owner of the contract.
 * @author Zachary Kilgore @ Xelora Technologies LLC
 * @dev Prevents accidental loss of tokens and ether erroneously sent to
 * this contract
 */
contract Recoverable is CanReclaimToken, Multiownable {
  using SafeERC20 for ERC20Basic;

  /**
   * @dev Transfer all ether held by the contract to the contract owner.
   */
  function reclaimEther() external onlyMultiOwner {
    owner.transfer(address(this).balance);
  }

}
