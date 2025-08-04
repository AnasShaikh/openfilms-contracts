// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract SimpleNFT is ERC721 {
    uint256 private _currentTokenId;
    mapping(uint256 => string) private _tokenURIs;

    constructor() ERC721("SimpleNFT", "SNFT") {}

    function mintNFT(string memory _tokenURI) external {
        uint256 newTokenId = _getNextTokenId();
        _mint(msg.sender, newTokenId);
        _tokenURIs[newTokenId] = _tokenURI;
    }

    function getTokenURI(uint256 _tokenId) external view returns (string memory) {
        return _tokenURIs[_tokenId];
    }

    function _getNextTokenId() private returns (uint256) {
        _currentTokenId++;
        return _currentTokenId;
    }
}
