🔐 AES-128 UVM Verification Environment

📌 Overview

This repository contains a complete UVM-based verification environment developed to verify an AES-128 encryption core written in Verilog.

The AES RTL design is originally taken from the following open-source repository:

🔗 Original AES Design:
https://github.com/michaelehab/AES-Verilog

## Features
- **Full UVM Architecture**: Complete UVM testbench hierarchy with all standard components
- **Constrained Random Testing**: Intelligent stimulus generation with weighted distributions
- **Python Reference Model**: Golden reference model integration for output verification
- **Automated Checking**: Self-checking scoreboard with pass/fail statistics
- **Coverage Driven**: Extensible framework for adding functional and code coverage
- **128-bit AES Support**: Validates AES-128 encryption with configurable key and data

## Architecture

### UVM Component Hierarchy

```
test
└── env
    ├── agent
    │   ├── sequencer
    │   ├── driver
    │   └── monitor
    ├── scoreboard
    └── subscriber
```

### Key Components

#### 1. **Interface (aes_if.sv)**
Defines the connection between testbench and DUT:
- `plain_text [127:0]` - Input plaintext
- `cipher_key [127:0]` - Encryption key
- `cipher_text [127:0]` - Output ciphertext

#### 2. **Sequence Item (sequence_item.svh)**
Transaction-level object with constrained randomization:
- **Weighted Distribution**:
  - 10% - All zeros (0x0)
  - 10% - All ones (0xFFFF...FFFF)
  - 80% - Random values

#### 3. **Sequences (sequence.svh)**
- `random_seq`: Generates 50 random transactions with constrained randomization
- Easily extensible for directed/corner case scenarios

#### 4. **Driver (driver.svh)**
Drives transactions from sequencer to DUT interface

#### 5. **Monitor (monitor.svh)**
Observes DUT interface and sends transactions to scoreboard via analysis port

#### 6. **Scoreboard (scoreboard.svh)**
**Python-Based Verification**:
- Writes input stimulus to `key.txt` (plaintext and key)
- Executes Python reference model (`aes_enc.py`)
- Reads expected output from `output.txt`
- Compares DUT output with reference model
- Maintains error and correct counters

#### 7. **Agent (agent.svh)**
Encapsulates driver, monitor, and sequencer

#### 8. **Environment (env.svh)**
Top-level container for all verification components

#### 9. **Test (test.svh)**
Test class that instantiates environment and runs sequences

## Prerequisites

### Software Requirements
- **SystemVerilog Simulator**: 
  - QuestaSim/ModelSim
    
- **Python Libraries**: 
  - `pycryptodome` or `pycrypto` (for AES reference implementation)

### Installation

Install required Python libraries:
```bash
pip install pycryptodome

