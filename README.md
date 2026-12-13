# Smart Cooling & Exhaust Fan Mechatronics (MATLAB / Simulink + CAD)

Mechatronics system design project combining Simulink control architecture, neural-network predictive cooling models, Simscape Multibody assembly simulation, and SolidWorks/STEP CAD geometry for an automated server/exhaust-fan cooling system.

## Contents

### Simulink Models (`.slx`)
- `SmartCoolingArch.slx` — Top-level smart cooling system architecture
- `Controller.slx`, `ErrorAnalyzer.slx`, `ErrorFeedback.slx` — Closed-loop controller & error handling
- `AmbientTempSensor.slx`, `ServerTempSensor.slx` — Temperature sensing subsystems
- `FanActuator.slx`, `DamperActuator.slx` — Fan and damper actuation models
- `PerformanceMonitor.slx`, `SafetyMonitor.slx` — Monitoring and safety logic
- `exhaustFanAssem1.slx`, `exhaustFanAssem11.slx`, `fanxx.slx` — Simscape Multibody exhaust fan assembly models

### MATLAB Scripts, Models & Datasets
- `coolingPredictFcn.m` — MATLAB neural-network prediction function
- `exhaustFanAssem1_DataFile.m`, `exhaustFanAssem1_DataFile1.m` — Simscape Multibody import parameter files (`exhaust fan Assem1.xml`)
- `trainedCoolingModel.mat`, `DamperAngleModel.mat`, `FanSpeedModel.mat`, `PredAmbientTempModel.mat`, `PredServerTempModel.mat` — Trained `.mat` models
- `predictive_cooling_10000_samples.csv`, `server_cooling_dataset_10000.csv`, `server_temperature_dataset_10000.csv` — 10,000-sample simulation/training datasets

### CAD Files
- `*.STEP` — Neutral STEP part geometry for exhaust fan and casing parts
- `solidworks/` — Native SolidWorks assembly (`.SLDASM`) and part (`.SLDPRT`) files
