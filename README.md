# 🏦 RISC-V IBAN Calculator & Validator

An interactive, low-level RISC-V Assembly application that computes and validates German International Bank Account Numbers (IBANs) from raw Bank Codes (BLZ) and Account Numbers (KNR)[cite: 1]. 

Driven by a deep curiosity for how high-level concepts translate to bare-metal operations, I built this project to explore low-level performance design, enforce strict register calling conventions, and implement custom string-based large number arithmetic (Horner's Method) within a containerized environment.

---

## 🛠️ Features & Architecture

To better understand memory and execution at the hardware level, I structured the application into modular subroutines. This allowed me to experiment with and safely handle complex pointer manipulation, character parsing, and modular math entirely in RISC-V assembly:

* **IBAN Extraction:** Parses a 22-character German IBAN and extracts its components into distinct target memory buffers[cite: 1].
* **Arbitrary-Precision String Modulo:** Calculates the remainder of a large decimal number given as a string[cite: 1]. Implements Horner's Method to prevent machine register overflows by processing data digit-by-digit[cite: 1].
* **Checksum Validation:** Reorders, substitutes ASCII alphanumeric characters (A=10, B=11, ..., Z=35), and validates the Modulo-97 checksum according to international standards[cite: 1].
* **IBAN Generation:** Calculates valid check digits by establishing the zero-padded difference from 98 and dynamically generates an output IBAN string[cite: 1].

---

## 🐳 Environment Setup (DevContainer)

This project includes full configuration for development isolation using Docker and VS Code DevContainers. To get started:

1. Ensure you have Docker and the VS Code "Dev Containers" extension installed.
2. Open this project directory in VS Code.
3. When prompted, click **"Reopen in DevContainer"** (or open the Command Palette and select `Dev Containers: Reopen in Container`).

---

## 🌐 How to Access and Run the GUI

The project features a full Python-backend web interface to interactively evaluate the RISC-V routines[cite: 1]. 

### 1. Launching the Interface
Inside your VS Code integrated terminal (within the DevContainer), execute the startup script[cite: 1]:
`./gui.sh`

### 2. Accessing the App
* **Default URL:** Open your web browser and navigate to `http://localhost:8082/`[cite: 1].
* **Port Forwarding Note:** If your computer is already utilizing port 8082, the DevContainer will map to a secondary dynamic port[cite: 1]. You can easily find the active link under the **Ports** tab next to your integrated VS Code terminal[cite: 1].

The interactive UI allows you to test individual components via three primary tabs: **Extract IBAN**, **Generate IBAN**, and **Large Modulo**[cite: 1].

---

## 🧪 Testing & Debugging

### ⚙️ Automated Testing
Run the provided automated Python test runner to validate implementation matching across test scenarios[cite: 1]:

* Run all public suite tests:
  `./run_tests.py`
* Run a specific isolated test case:
  `./run_tests.py -t test_check_win1`
* Run your own custom test cases:
  `./run_tests.py -d student`

### 🪲 Low-Level Debugging (Venus)
One of the most fascinating parts of building in assembly is watching the hardware state change in real-time. By integrating the VENUS RISC-V Simulator/Debugger in VS Code, the environment is set up to visually step through code instructions, inspect machine registers, and monitor the call stack and memory addresses.
