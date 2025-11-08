# 🪙 Zeni Token

A simple ERC20 token named **Zeni (ZEN)** built using [OpenZeppelin](https://github.com/OpenZeppelin/openzeppelin-contracts) and deployed via [Foundry](https://book.getfoundry.sh/).

---

## 📄 Overview

The **Zeni** token is a minimal ERC20 implementation designed for learning, testing, or as a boilerplate for more complex token projects.

- **Token Name:** Zeni  
- **Symbol:** ZEN  
- **Decimals:** 18  
- **Initial Supply:** 1000 ZEN (minted to the deployer)

---

## 🧱 Project Structure

```
├── src/
│   └── Zeni.sol              # ERC20 token contract
├── script/
│   └── DeployZeni.s.sol      # Deployment script
├── test/
│   └── Zeni.t.sol            # Foundry test suite
```

---

## ⚙️ Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) installed (`forge`, `cast`, etc.)
- [OpenZeppelin Contracts v5+](https://docs.openzeppelin.com/contracts) dependency added  
  ```bash
  forge install OpenZeppelin/openzeppelin-contracts
  ```

---

## 🚀 Deployment

1. Compile the contracts:
   ```bash
   forge build
   ```

2. Deploy to your preferred network:
   ```bash
   forge script script/DeployZeni.s.sol --broadcast --rpc-url <YOUR_RPC_URL> --private-key <YOUR_PRIVATE_KEY>
   ```

3. The deployer address will automatically receive the total initial supply of 1000 ZEN.

---

## 🧪 Testing

Run the complete test suite:

```bash
forge test -vv
```

The test suite (`Zeni.t.sol`) includes:

- ✅ Metadata verification (`name`, `symbol`, `decimals`)
- ✅ Initial supply and deployer balance checks  
- ✅ Transfers and balance updates  
- ✅ Approval and `transferFrom` logic  
- ✅ Event emission (`Transfer`, `Approval`)  
- ✅ Custom error checks for insufficient balances (OZ v5-compatible)  
- ✅ Fuzz testing of transfers

---

## 🧩 Contract Summary

### `Zeni.sol`
```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Zeni is ERC20 {
    constructor(uint256 initialSupply) ERC20("Zeni", "ZEN") {
        _mint(msg.sender, initialSupply);
    }
}
```

### `DeployZeni.s.sol`
```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {Zeni} from "../src/Zeni.sol";

contract DeployZeni is Script {
    uint256 public constant INITIAL_SUPPLY = 1000 ether;

    function run() external {
        vm.startBroadcast();
        new Zeni(INITIAL_SUPPLY);
        vm.stopBroadcast();
    }
}
```

---

## 🧰 Useful Commands

| Command          | Description                         |
| ---------------- | ----------------------------------- |
| `forge build`    | Compile contracts                   |
| `forge test`     | Run all tests                       |
| `forge coverage` | Generate test coverage              |
| `forge script`   | Run or broadcast deployment scripts |
| `cast call`      | Interact with deployed contracts    |

---

## 🪞 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

> 💡 *Tip:* You can fork this repo and modify `Zeni.sol` to create your own custom ERC20 token — just update the name, symbol, and supply logic as needed!
