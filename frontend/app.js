const VAULT_ADDRESS = "0x610178da211fef7d417bc0e6fed39f05609ad788";

const ABI = [
  "function deposit() payable",
  "function withdraw(uint256)",
  "function balances(address) view returns (uint256)",
  "function unlockTime(address) view returns (uint256)"
];

let provider;
let signer;
let vault;

// --- Button bindings ---
document.getElementById("connectBtn").onclick = connect;
document.getElementById("depositBtn").onclick = deposit;
document.getElementById("withdrawBtn").onclick = withdraw;
document.getElementById("refreshBtn").onclick = loadData;

// --- Web3 Logic ---
async function connect() {
  provider = new ethers.BrowserProvider(window.ethereum);
  await provider.send("eth_requestAccounts", []);
  signer = await provider.getSigner();

  vault = new ethers.Contract(VAULT_ADDRESS, ABI, signer);

  document.getElementById("account").innerText =
    "Connected: " + await signer.getAddress();
}

async function deposit() {
  const eth = document.getElementById("depositAmount").value;
  setStatus("Depositing...");

  const tx = await vault.deposit({
    value: ethers.parseEther(eth)
  });
  await tx.wait();

  setStatus("Deposit successful");
}

async function withdraw() {
  const eth = document.getElementById("withdrawAmount").value;
  setStatus("Withdrawing...");

  try {
    const tx = await vault.withdraw(ethers.parseEther(eth));
    await tx.wait();
    setStatus("Withdraw successful");
  } catch {
    setStatus("Withdraw failed (locked?)");
  }
}

async function loadData() {
  const addr = await signer.getAddress();
  const bal = await vault.balances(addr);
  const unlock = await vault.unlockTime(addr);

  document.getElementById("balance").innerText =
    "Balance: " + ethers.formatEther(bal) + " ETH";

  document.getElementById("unlock").innerText =
    "Unlock: " + new Date(Number(unlock) * 1000).toLocaleString();
}

function setStatus(msg) {
  document.getElementById("txStatus").innerText = msg;
}
