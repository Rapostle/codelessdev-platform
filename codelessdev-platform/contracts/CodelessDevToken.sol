// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/security/Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CodelessDevToken is ERC20, ERC20Burnable, Pausable, Ownable {
    
    mapping(address => bool) private _blacklist;
    bool public mintingEnabled;
    uint256 public maxSupply;
    
    event Blacklisted(address indexed account);
    event RemovedFromBlacklist(address indexed account);
    
    constructor(
        string memory name,
        string memory symbol,
        uint256 initialSupply,
        uint256 _maxSupply,
        bool _mintingEnabled,
        address initialOwner
    ) ERC20(name, symbol) Ownable(initialOwner) {
        maxSupply = _maxSupply;
        mintingEnabled = _mintingEnabled;
        _mint(initialOwner, initialSupply);
    }
    
    // Minting function (only if enabled)
    function mint(address to, uint256 amount) public onlyOwner {
        require(mintingEnabled, "Minting is not enabled");
        require(totalSupply() + amount <= maxSupply, "Exceeds max supply");
        _mint(to, amount);
    }
    
    // Pause/Unpause functions
    function pause() public onlyOwner {
        _pause();
    }
    
    function unpause() public onlyOwner {
        _unpause();
    }
    
    // Blacklist functions
    function blacklist(address account) public onlyOwner {
        _blacklist[account] = true;
        emit Blacklisted(account);
    }
    
    function removeFromBlacklist(address account) public onlyOwner {
        _blacklist[account] = false;
        emit RemovedFromBlacklist(account);
    }
    
    function isBlacklisted(address account) public view returns (bool) {
        return _blacklist[account];
    }
    
    // Override transfer functions to add pausable and blacklist checks
    function _beforeTokenTransfer(
        address from,
        address to,
        uint256 amount
    ) internal override whenNotPaused {
        require(!_blacklist[from], "Sender is blacklisted");
        require(!_blacklist[to], "Recipient is blacklisted");
        super._beforeTokenTransfer(from, to, amount);
    }
}
