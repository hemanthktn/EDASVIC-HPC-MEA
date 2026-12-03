# EDASVIC-HPC-MEA – Cloud Storage Integrity Verification System

EDASVIC-HPC-MEA is an enhanced cloud storage integrity verification framework designed for Industrial Internet Platforms (IIPs). The project extends the existing EDASVIC storage verification scheme by proposing a Hybrid Polynomial Commitment with Merkle-Enhanced Accumulator (HPC-MEA) approach.

The proposed framework combines polynomial commitment and Merkle-tree-based verification to improve data integrity, verification accuracy, security, and scalability. It supports dynamic data operations such as insertion, deletion, and modification while aiming to reduce computational overhead at fog nodes.

## Features

- Secure file upload and storage
- Decentralized storage using IPFS
- Blockchain-based data verification
- User registration and login system
- Owner and verifier functionalities
- File integrity checking
- Smart contract integration
- Dynamic data operations
- Polynomial commitment-based authentication
- Merkle-tree-assisted integrity verification
- Enhanced data tamper detection

## Technologies Used

- Frontend
  - HTML
  - CSS
  - JavaScript

- Backend
  - Python
  - Flask

- Blockchain
  - Solidity
  - Truffle
  - Ganache

- Storage
  - IPFS (InterPlanetary File System)

- Cryptography
  - Polynomial Commitment
  - Merkle Tree
  - SHA-256 / SHA-3

- Development Tools
  - VS Code
  - PyCharm

## Project Structure

```text
EDASVIC-HPC-MEA/
│
├── app.py
│
├── contracts/
│
├── migrations/
│   ├── 1_initial_migration.js
│   └── 2_deploy_contracts.js
│
├── build/
│
├── static/
│   └── styles.css
│
├── templates/
│   ├── index.html
│   ├── login.html
│   ├── register.html
│   ├── files.html
│   ├── chunks.html
│   ├── chunk_details.html
│   └── owner_dashboard.html
│
├── test/
├── ipfs/
├── uploads/
│
├── EDASVIC.sol
├── Migrations.sol
├── Start_IPFS.bat
└── README.md
```

## Installation Steps

### 1. Clone Repository

```bash
git clone https://github.com/hemantktn/EDASVIC-HPC-MEA.git
cd EDASVIC-HPC-MEA
```

### 2. Install Dependencies

Install Python dependencies:

```bash
pip install flask
pip install web3
pip install ipfshttpclient
```

Install Node.js dependencies and the required blockchain development tools if they are not already installed.

### 3. Start Ganache

- Open Ganache.
- Create a local blockchain workspace.
- Start the blockchain network.

### 4. Deploy Smart Contract

Run the following command:

```bash
truffle migrate
```

### 5. Start IPFS

Run:

```bash
Start_IPFS.bat
```

Alternatively:

```bash
ipfs daemon
```

### 6. Run Application

Start the application:

```bash
python app.py
```

Open your browser:

```text
http://127.0.0.1:5000
```

## Workflow

1. User registers and logs into the system.
2. The data owner uploads files to the application.
3. Files are processed and stored using IPFS.
4. Authentication information is generated for data verification.
5. File-related information is maintained through blockchain smart contracts.
6. The Third-Party Verifier (TPV) initiates verification challenges.
7. The system verifies data integrity and detects unauthorized modifications.
8. Dynamic data operations such as insertion, deletion, and modification are supported.

## Advantages

- Improved data integrity verification.
- Enhanced tamper detection.
- Decentralized file storage.
- Blockchain-based verification transparency.
- Efficient dynamic data management.
- Hierarchical integrity verification.
- Improved scalability for Industrial Internet Platforms.
- Reduced computational overhead at fog nodes.

## Future Enhancements

- Further optimization of the HPC-MEA verification framework.
- Improved cryptographic efficiency.
- Large-scale industrial data integration.
- Real-time data integrity monitoring.
- Enhanced third-party verification.
- Advanced security mechanisms for Industrial Internet Platforms.

## License

This project is developed for educational and academic purposes.
