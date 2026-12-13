% SETUP_COOLING_WORKSPACE Initializes MATLAB workspace for Smart Cooling models.
% Run this script from the repository root before opening or simulating .slx models.

repoDir = fileparts(mfilename('fullpath'));
addpath(repoDir);

% Load Simscape Multibody data (populates smiData in base workspace)
if exist('exhaustFanAssem1_DataFile1.m', 'file')
    run(fullfile(repoDir, 'exhaustFanAssem1_DataFile1.m'));
elseif exist('exhaustFanAssem1_DataFile.m', 'file')
    run(fullfile(repoDir, 'exhaustFanAssem1_DataFile.m'));
end

% Load trained .mat models
matFiles = { ...
    'trainedCoolingModel.mat', ...
    'DamperAngleModel.mat', ...
    'FanSpeedModel.mat', ...
    'PredAmbientTempModel.mat', ...
    'PredServerTempModel.mat' ...
};

for k = 1:numel(matFiles)
    matPath = fullfile(repoDir, matFiles{k});
    if exist(matPath, 'file')
        load(matPath);
    end
end

disp('Smart Cooling workspace initialized successfully.');
