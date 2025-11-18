# CodelessDev - Token Deployment Platform

A complete no-code token creation platform with liquidity lock and DEX integration features.

## 🚀 Features

- **Multi-Chain Support**: Deploy on BSC, Ethereum, Polygon, Arbitrum, Base
- **Token Creator**: Create ERC-20/BEP-20 tokens with advanced features
- **Liquidity Lock**: Lock LP tokens to build investor trust
- **Add Liquidity**: Integrate with PancakeSwap/Uniswap
- **Dashboard**: Manage all your created tokens
- **Advanced Features**:
  - Mintable (create more tokens later)
  - Burnable (destroy tokens)
  - Pausable (pause transfers)
  - Blacklist (block addresses)

## 📁 Project Structure

```
codelessdev-platform/
├── index.html              # Main application (frontend)
├── contracts/              # Smart contracts
│   ├── CodelessDevToken.sol   # Token contract
│   └── LiquidityLocker.sol    # Liquidity lock contract
├── deploy/                 # Deployment scripts
├── package.json           # Dependencies
└── README.md              # This file
```

## 🛠️ Setup Instructions

### Option 1: Quick Deploy (Vercel/Netlify)

1. **Upload to GitHub**:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin YOUR_GITHUB_REPO
   git push -u origin main
   ```

2. **Deploy to Vercel**:
   - Go to https://vercel.com
   - Click "New Project"
   - Import your GitHub repository
   - Click "Deploy"
   - Done! Your site is live

### Option 2: Local Development

1. **Install a local server**:
   ```bash
   # Using Python
   python -m http.server 8000
   
   # Or using Node.js
   npx serve .
   ```

2. **Open in browser**:
   ```
   http://localhost:8000
   ```

## 🔧 Smart Contract Deployment

### Prerequisites

1. Install Node.js (https://nodejs.org)
2. Install Hardhat:
   ```bash
   npm install --save-dev hardhat
   npm install @openzeppelin/contracts
   npm install --save-dev @nomicfoundation/hardhat-toolbox
   ```

### Deploy Contracts

1. **Initialize Hardhat**:
   ```bash
   npx hardhat
   # Select "Create a JavaScript project"
   ```

2. **Copy contracts to Hardhat**:
   ```bash
   cp contracts/*.sol hardhat-project/contracts/
   ```

3. **Configure hardhat.config.js**:
   ```javascript
   require("@nomicfoundation/hardhat-toolbox");

   module.exports = {
     solidity: "0.8.20",
     networks: {
       bscTestnet: {
         url: "https://data-seed-prebsc-1-s1.binance.org:8545/",
         chainId: 97,
         accounts: [process.env.PRIVATE_KEY]
       },
       bscMainnet: {
         url: "https://bsc-dataseed.binance.org/",
         chainId: 56,
         accounts: [process.env.PRIVATE_KEY]
       }
     }
   };
   ```

4. **Create .env file**:
   ```
   PRIVATE_KEY=your_wallet_private_key_here
   ```

5. **Deploy**:
   ```bash
   npx hardhat run scripts/deploy.js --network bscTestnet
   ```

## 🎨 Customization

### Change Colors

Edit the CSS in `index.html`:

```css
.gradient-bg { 
    background: linear-gradient(135deg, #YOUR_COLOR1 0%, #YOUR_COLOR2 100%); 
}
```

### Add New Features

1. Edit the smart contract in `contracts/CodelessDevToken.sol`
2. Redeploy the contract
3. Update the ABI in `index.html`

## 🔐 Security Notes

**IMPORTANT**: Before launching on mainnet:

1. ✅ Get smart contracts audited (CertiK, Hacken, etc.)
2. ✅ Test thoroughly on testnets
3. ✅ Never share your private keys
4. ✅ Use a hardware wallet for contract ownership
5. ✅ Implement multi-sig for critical functions

### Recommended Auditors

- **CertiK**: https://www.certik.com (Cost: $5,000-$15,000)
- **Hacken**: https://hacken.io (Cost: $5,000-$20,000)
- **OpenZeppelin**: https://openzeppelin.com (Premium service)

## 💰 Cost Estimates

### Deployment Costs (Gas Fees)

- **BSC Mainnet**: $0.50 - $2
- **BSC Testnet**: FREE
- **Polygon**: $0.10 - $0.50
- **Ethereum**: $15 - $50
- **Arbitrum**: $1 - $5
- **Base**: $0.50 - $3

### Development Costs

- **Smart Contract Audit**: $5,000 - $15,000
- **Domain Name**: $10 - $15/year
- **Hosting**: FREE (Vercel/Netlify)
- **Marketing**: Variable

## 📱 Testing

### Test on BSC Testnet

1. Get test BNB from faucet: https://testnet.binance.org/faucet-smart
2. Switch MetaMask to BSC Testnet
3. Deploy your token (FREE)
4. Test all features

### Test Checklist

- [ ] Connect wallet works
- [ ] Token deployment successful
- [ ] All features work (mint, burn, pause, blacklist)
- [ ] Liquidity lock works
- [ ] Dashboard displays tokens
- [ ] Mobile responsive

## 🚀 Going to Production

### Pre-Launch Checklist

1. **Smart Contracts**:
   - [ ] Audited by professional firm
   - [ ] Tested on testnet
   - [ ] Ownership transferred to multi-sig
   - [ ] Emergency pause mechanism tested

2. **Frontend**:
   - [ ] All features working
   - [ ] Mobile responsive
   - [ ] Error handling implemented
   - [ ] Loading states added

3. **Legal**:
   - [ ] Terms of service
   - [ ] Privacy policy
   - [ ] Compliance with local regulations
   - [ ] Disclaimer about risks

4. **Marketing**:
   - [ ] Social media accounts
   - [ ] Community (Telegram/Discord)
   - [ ] Website analytics
   - [ ] Customer support system

## 🐛 Common Issues & Fixes

### "User rejected transaction"
- User canceled in MetaMask
- Ask them to try again

### "Insufficient funds"
- User doesn't have enough BNB/ETH for gas
- Tell them to add more native currency

### "Gas estimation failed"
- Network congestion
- Try increasing gas limit manually
- Wait and retry

### "Contract deployment failed"
- Check you're on correct network
- Ensure enough gas
- Verify contract code compiles

## 📞 Support

For issues or questions:
- Create an issue on GitHub
- Email: support@codelessdev.org
- Telegram: @codelessdev

## 📄 License

MIT License - See LICENSE file

## ⚠️ Disclaimer

This platform is provided as-is. Users are responsible for:
- Testing thoroughly before mainnet deployment
- Getting smart contracts audited
- Compliance with local regulations
- Security of their private keys

**Never deploy unaudited contracts with real user funds!**

## 🎯 Roadmap

### Phase 1 (Current)
- ✅ Token creator
- ✅ Multi-chain support
- ✅ Basic features
- ✅ Liquidity lock

### Phase 2 (Coming Soon)
- [ ] Automated liquidity addition
- [ ] Token presale/ICO platform
- [ ] Staking platform
- [ ] NFT integration

### Phase 3 (Future)
- [ ] DAO creation
- [ ] Token vesting
- [ ] Multi-sig wallet
- [ ] Mobile app

## 🙏 Credits

Built with:
- OpenZeppelin Contracts
- Ethers.js
- Tailwind CSS
- Font Awesome

---

**Ready to launch?** Follow the setup instructions and deploy your platform!

Need help? Check out our documentation or reach out to the community.
