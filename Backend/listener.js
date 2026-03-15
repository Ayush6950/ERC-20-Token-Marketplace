const { ethers } = require('ethers');
const pool = require('./db');
require('dotenv').config();

// Load ABI from Foundry's compiled output
const abi = require('/root/projects/Erc-20/Contracts/out/MarketplaceToken.sol/Marketplace.json').abi;

async function startListener() {
  // Connect to Anvil via WebSocket
  const provider = new ethers.WebSocketProvider('ws://localhost:8545');

  const contract = new ethers.Contract(
    process.env.CONTRACT_ADDRESS,
    abi,
    provider
  );

  console.log('Listening for blockchain events...');

  // When an item is listed on-chain → save to DB
  contract.on('ItemListed', async (itemId, seller, name, price) => {
    console.log('ItemListed event caught:', name);
    await pool.query(
      'INSERT INTO items (name, price, seller) VALUES ($1, $2, $3)',
      [name, price.toString(), seller]
    );
  });

  // When an item is sold on-chain → mark as sold in DB
  contract.on('ItemSold', async (itemId, buyer, seller, price, event) => {
    console.log('ItemSold event caught, itemId:', itemId);
    await pool.query(
      'UPDATE items SET is_sold = true WHERE id = $1',
      [itemId.toString()]
    );
    await pool.query(
      'INSERT INTO transactions (item_id, buyer, seller, price, tx_hash) VALUES ($1,$2,$3,$4,$5)',
      [itemId.toString(), buyer, seller, price.toString(), event.log.transactionHash]
    );
  });
}

startListener().catch(console.error);

