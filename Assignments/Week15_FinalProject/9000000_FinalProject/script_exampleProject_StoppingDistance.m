%% script_exampleProject_StoppingDistance.m
% An example of a project folder that is ready to submit, for the made-up
% student 9000000. It shows what the final project's menu looks for: one
% script to run, and one image of the output to expect. It is much smaller
% than a real project.
%
% The example: how far does a car travel while it brakes to a stop on dry,
% wet and icy roads? With every tire at its friction limit, the braking
% deceleration is mu*g, so the stopping distance is U^2/(2*mu*g).
%
% Run this script from the repo's root folder. It saves its plot as
% exampleProject_StoppingDistance.png, beside this script.

% REVISION HISTORY:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu
% - First write of the script (W121; drafted with Claude)

% TO-DO:
% - 2026_12_11 by Sean Brennan, sbrennan@psu.edu
%   % * (add to-do items here)

%% Set the inputs
g = 9.81;                             % gravity, in m/s^2
speeds = (0:0.5:35)';                 % speeds when braking starts, in m/s
roadNames = {'Dry road','Wet road','Ice'};
frictionCoefficients = [0.9 0.5 0.1]; % typical values, one per road

%% Calculate the stopping distances
% One row per speed, one column per road
stoppingDistances = speeds.^2 ./ (2*frictionCoefficients*g);

%% Plot the results
figNum = 4444; % an arbitrary figure number
figureHandle = figure(figNum);
clf(figureHandle);
axesHandle = axes(figureHandle);
plot(axesHandle, speeds, stoppingDistances, 'LineWidth', 3);
grid(axesHandle, 'on');
ylim(axesHandle, [0 200]);
xlabel(axesHandle, 'Speed when braking starts (m/s)');
ylabel(axesHandle, 'Stopping distance (m)');
title(axesHandle, 'Example project: stopping distance');
legend(axesHandle, roadNames, 'Location', 'northwest');

%% Save the plot as the image of the expected output
projectFolder = fileparts(mfilename('fullpath'));
exportgraphics(figureHandle, fullfile(projectFolder,'exampleProject_StoppingDistance.png'));
