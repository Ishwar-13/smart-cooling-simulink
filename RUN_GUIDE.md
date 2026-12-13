# Run Guide — Smart Cooling & Exhaust Fan Mechatronics

## 1. Required System Tools & MATLAB Version
- **MATLAB R2025b** (recommended — `SmartCoolingArch.slx`, `Controller.slx`, and `exhaustFanAssem11.slx` were saved in R2025b; `exhaustFanAssem1.slx` was saved in R2025a)
- **SolidWorks** *(Optional — only needed to edit `solidworks/*.SLDASM` and `*.SLDPRT`; Simscape uses the included `.STEP` files directly)*

## 2. Required MATLAB Toolboxes & Libraries
- **Simulink** — Core block diagrams (`Controller.slx`, sensors, actuators, monitors)
- **System Composer** — Top-level architecture (`SmartCoolingArch.slx`)
- **Simscape** & **Simscape Multibody** — Exhaust fan 3D multibody simulation (`exhaustFanAssem11.slx`, `exhaustFanAssem1.slx`, `fanxx.slx`)
- **Plain MATLAB** — Runs `coolingPredictFcn.m` and `exhaustFanAssem1_DataFile*.m` (no extra toolbox required to evaluate `coolingPredictFcn`)

---

## 3. Commands to Run in MATLAB

Open MATLAB and run the following commands in the repository folder:

```matlab
% 1. Initialize path, smiData (Multibody parameters), and .mat models
setup_cooling_workspace

% 2. (Optional) Test the neural network prediction function in MATLAB
% Input: 2x1 vector [ambientTemp; serverTemp], Output: 5x1 prediction vector
y = coolingPredictFcn([25; 45]);
disp(y)

% 3. Open and simulate the top-level System Composer / Simulink architecture
open_system('SmartCoolingArch.slx')
sim('SmartCoolingArch')

% 4. Or open and simulate the Simscape Multibody exhaust fan assembly (R2025b)
open_system('exhaustFanAssem11.slx')
sim('exhaustFanAssem11')
```

> **Note:** `exhaustFanAssem1.slx` and `exhaustFanAssem11.slx` store original Windows `SourceFile` paths in model metadata; running `setup_cooling_workspace` first guarantees `smiData` and `.STEP` files resolve cleanly on any OS.
