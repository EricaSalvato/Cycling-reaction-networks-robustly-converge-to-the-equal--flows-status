This repository contains MATLAB codes accompanying the paper:

**"Cycling reaction networks robustly converge to the equal–flows status"**  
(submitted to *IEEE Transactions on Automatic Control*).

*Authors: Franco Blanchini, Erica Salvato*

The scripts implement and simulate chemical reaction networks under mass-action kinetics with cycling structures, showcasing convergence and counterexamples discussed in the paper.

---

## 📂 Repository Structure

- **`cycle_data.m`**  
  Defines the **stoichiometric matrix** `S`, the **kinetic parameters** `k`, the **input flows** `u`, and the **initial concentrations** `x_0` for different test cases.  
  Each dataset corresponds to one of the scenarios analyzed in the paper.

  **Available datasets:**
  1. **Degradations at external nodes**  
  2. **No degradations at external nodes**  
  3. **Example in the paper**  
  4. **Example in the paper (no external degradation)**  
  5. **Counterexample: non-uniqueness of equilibrium, no inputs**  
  6. **Counterexample: non-uniqueness of equilibrium, one input**

- **`cicle_S.m`**  
  Runs the **time simulation** of the chemical network defined in `cycle_data.m`.  
  Implements the dynamics:
  \[
  \dot{x} = S \, r(x) + u
  \]
  with **mass-action kinetics**:
  \[
  r(x) = k \odot \exp(R \log(x)),
  \]
  where \(R = -\min(0, S^T)\).  

  The script simulates the system

- **`2025_Cycling.pdf`**
  Copy of the manuscript submitted to TAC
