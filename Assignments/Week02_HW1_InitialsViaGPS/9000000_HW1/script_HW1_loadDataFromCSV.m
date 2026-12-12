%% script_HW1_loadDataFromCSV.m
% A worked example of how to save GPS data as a CSV file and load it back
% into MATLAB. Some phone apps save their recordings as CSV files instead
% of .mat files; this script shows how to read those.
%
% A CSV ("comma-separated values") file is plain text: one row of data per
% line, with the numbers in each row separated by commas. You can open one
% in a text editor or in Excel to see what is inside.
%
% Run this script from the repo's root folder (the folder that holds
% script_demo_2026Fall.m or script_demo_VDCore.m). It does not change any
% file in the repo: the CSV files it makes go to a temporary folder.
%
% Steps:
%   1. Load one of the example GPS logs (.mat) stored in this folder
%   2. Save latitude, longitude and speed as a CSV file, two ways
%   3. Load the CSV files back, two ways (readmatrix and readtable)
%   4. Plot the loaded data to check it matches
%
% See also script_HW1_plotDataFromGPS.m in this folder, which plots your
% own drive from a CSV file once you set flag_useExampleData = false.

% REVISION HISTORY:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu
% - First write of the script, from the CSV helper that printed numbers
%   % with commas (W013, Q198; drafted with Claude)

% TO-DO:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

%% 1. Load one example GPS log
% The folder that holds the example data. pwd is the repo's root folder.
dataStorageFolder = fullfile(pwd,'Assignments','Week02_HW1_InitialsViaGPS','9000000_HW1');

% Find the example .mat files and load the first one
matFilesInFolder = dir(fullfile(dataStorageFolder,'*.mat'));
exampleFile = fullfile(dataStorageFolder, matFilesInFolder(1).name);
loadedData = load(exampleFile,'Position');

% Put the three columns we need side by side: latitude, longitude, speed
latitude  = loadedData.Position.latitude;
longitude = loadedData.Position.longitude;
speed     = loadedData.Position.speed;      % meters per second
positionsAndSpeeds = [latitude longitude speed];
fprintf(1,'Loaded %d rows from %s\n', size(positionsAndSpeeds,1), matFilesInFolder(1).name);

%% 2. Save the data as CSV files
% The CSV files go to MATLAB's temporary folder, so the repo is not changed
csvFolder = tempdir;

% Way A: writematrix, one line of code. Numbers only, no column names.
csvFileNumbersOnly = fullfile(csvFolder,'exampleDrive_numbersOnly.csv');
writematrix(positionsAndSpeeds, csvFileNumbersOnly);

% Way B: write the text yourself with fprintf, with a first line of column
% names. This is what many phone apps do. '%.8f' writes 8 digits after the
% decimal point: latitude and longitude need many digits, since 0.00001
% degrees is about 1 meter.
csvFileWithHeader = fullfile(csvFolder,'exampleDrive_withHeader.csv');
fileID = fopen(csvFileWithHeader,'w');
fprintf(fileID,'latitude,longitude,speed\n');               % the header line
for ith_row = 1:size(positionsAndSpeeds,1)
	fprintf(fileID,'%.8f,%.8f,%.8f\n', positionsAndSpeeds(ith_row,:));
end
fclose(fileID);

% Show the first lines of the file, as a text editor would
fprintf(1,'\nThe first lines of %s:\n', csvFileWithHeader);
fileText = readlines(csvFileWithHeader);
fprintf(1,'\t%s\n', fileText(1:4));

%% 3. Load the CSV files back
% readmatrix: gives a plain matrix of numbers. It skips a header line of
% text by itself, so it works on both files.
dataFromNumbersOnly = readmatrix(csvFileNumbersOnly);
dataFromWithHeader  = readmatrix(csvFileWithHeader);

% readtable: keeps the column names from the header line, so each column
% can be used by name. Use this when the file has a header.
tableFromWithHeader = readtable(csvFileWithHeader);
latitudeFromTable  = tableFromWithHeader.latitude;
longitudeFromTable = tableFromWithHeader.longitude;
speedFromTable     = tableFromWithHeader.speed;

% Check: the loaded data should match what was saved (up to the digits
% written to the file)
maxDifference = max(abs(dataFromWithHeader - positionsAndSpeeds), [], 'all');
fprintf(1,'\nLargest difference between saved and loaded data: %.2g\n', maxDifference);
fprintf(1,'Rows loaded: readmatrix %d and %d, readtable %d\n', ...
	size(dataFromNumbersOnly,1), size(dataFromWithHeader,1), height(tableFromWithHeader));

%% 4. Plot the loaded data
% Plain MATLAB plotting: longitude on the x-axis, latitude on the y-axis,
% each point colored by its speed in miles per hour
figNum = 3333;   % an arbitrary figure number
figure(figNum); clf;
speedMph = 2.23694 * speedFromTable;   % there are 2.23694 mph in 1 m/s
scatter(longitudeFromTable, latitudeFromTable, 10, speedMph, 'filled');
axis equal; grid on;
xlabel('Longitude (degrees)');
ylabel('Latitude (degrees)');
title('GPS data loaded from a CSV file');
colormap(turbo);
colorbarHandle = colorbar;
colorbarHandle.Label.String = 'Speed (mph)';
