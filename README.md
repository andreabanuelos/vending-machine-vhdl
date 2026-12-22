# Vending machine — digital design in VHDL

![VHDL](https://img.shields.io/badge/VHDL-FPGA-8A2BE2)
![Xilinx ISE](https://img.shields.io/badge/Xilinx-ISE%20Project%20Navigator-E01F27)

A vending machine designed from logic gates up and implemented on an FPGA.
It accepts 5, 10 and 20 cent coins, adds them up, compares the total with the
price and sells the product, all driven by a finite state machine.

Final project for *Sistema Digitalak Diseinatzeko Oinarriak* (Fundamentals of
Digital Systems Design) at **UPV/EHU**, 1st year, 2025/26. Built with VHDL
modules and schematics in Xilinx ISE (Project Navigator). Signal names are in Basque.

<p align="center"><img src="docs/vending-machine.png" alt="Top-level schematic" width="760"></p>

## Architecture

The design is modular: small blocks are built and tested first, then combined.

| Block | What it does | How |
| --- | --- | --- |
| **1-bit and 5-bit adder** | Adds two numbers; flags for negative (N), overflow (OV) and zero (Z) | Schematic |
| **Register** | Stores the accumulated money; load (`KARGA`) and clear (`GARBI`) | [`erregistro.vhd`](src/erregistro.vhd) |
| **Accumulator** | Adder + register: adds each new coin to the total | Schematic |
| **Coin decoder** | `001` → 5c, `010` → 10c, `100` → 20c | [`txanpon_balio.vhd`](src/txanpon_balio.vhd) |
| **Comparator** | Total vs. price (greater / equal / less) | [`konparadorea.vhd`](src/konparadorea.vhd) |
| **Frequency divider** | Board clock → 2 Hz, so state changes are visible | [`maiz_zati.vhd`](src/maiz_zati.vhd) |
| **Control unit** | Moore state machine that drives the rest of the system | [`kontrolunitate.vhd`](src/kontrolunitate.vhd) |
| **Timer** | Down counter + synchronous sequential circuit | [`kontagailua.vhd`](src/kontagailua.vhd) + schematic |

### Control unit (state machine)

```mermaid
stateDiagram-v2
    [*] --> ITXARON
    ITXARON --> SARTU1: coin in
    SARTU1 --> SARTU2: coin still pressed
    SARTU1 --> SALDU: coin released
    SARTU2 --> SALDU: released, no sale
    SARTU2 --> ITXARON: released, sale
    SALDU --> ITXARON: sale
    SALDU --> SARTU1: another coin
```

| State | Meaning | Outputs |
| --- | --- | --- |
| `ITXARON` | Waiting, total cleared | `GARBI = 1` |
| `SARTU1` | Coin inserted, add it to the total | `KARGA = 1` |
| `SARTU2` | Wait for the coin button to be released, so each coin counts once | — |
| `SALDU` | Waiting for more coins or for the sale | — |

## Schematics

| | |
| --- | --- |
| **1-bit full adder** ![](docs/1-bit-adder.png) | **5-bit adder with N, OV, Z flags** ![](docs/5-bit-adder.png) |
| **Process unit** ![](docs/process-unit.png) | **Price comparator** ![](docs/price-comparator.png) |
| **Timer** ![](docs/timer.png) | |

## Project structure

```
src/    VHDL modules
docs/   schematics exported from Xilinx ISE
```

## Authors

Andrea Bañuelos and Nahia Hormaza.
