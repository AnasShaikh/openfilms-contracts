
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/IERC721.sol";

contract MyContract {
    address public nftContractAddress;

    function setNFTContractAddress(address _address) external {
        nftContractAddress = _address;
    }

    function verifyTokenOwnership(uint256 tokenId) public view returns (bool) {
        require(nftContractAddress != address(0), "NFT contract address not set");
        return IERC721(nftContractAddress).ownerOf(tokenId) == msg.sender;
    }
}

