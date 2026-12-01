% script_solve_HW4_VehicleParameters.m
% shows how to enter vehicle parameters

% REVISION HISTORY:
%
% 2026_11_03 by Sean Brennan, sbrennan@psu.edu
% - In script_solve_HW4_VehicleParameters.m
%   % * Wrote the code originally, 
%   % * Using script_HW2_FirstOrderEngineModelRK4 as starter

% TO-DO:
%
% 2026_11_03 by Sean Brennan, sbrennan@psu.edu
% - (fill in to-do items here)


%% Set up the workspace
close all

%% Code starts here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  __  __       _
% |  \/  |     (_)
% | \  / | __ _ _ _ __
% | |\/| |/ _` | | '_ \
% | |  | | (_| | | | | |
% |_|  |_|\__,_|_|_| |_|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;

% Set up vehicle parameters. RENAME the file to match the year,
% manufacturer, make, and trim line following the same format here: same
% order, no spaces, first letter capitalized and other letters lower-case
% CHANGE THIS NAME TO MATCH THE VEHICLE
thisDataFileName = 'vehicleParameters_2013ToyotaPriusFour.mat';
vehicleParametersFile = fullfile(pwd,'Data',thisDataFileName);

%%%%%%%%%%
% Call the function
% Set figNum to anything but -1 to enter menu. Set to -1 to skip menu.
figNum = 1;
vehicleParameters = fcn_VD_getStudentVehicle((vehicleParametersFile), (figNum));

% Copy results to this folder
fprintf(1,'Copying parameters file to student folder:\n');
f = which('script_solve_HW4_VehicleParameters');      % full path or 'built-in' or empty
thisFolder = fileparts(f);
[status,msg] = copyfile(vehicleParametersFile,fullfile(thisFolder,thisDataFileName));
if 1~=status
    error('Had problem copying file to local directory... message is: %s\n',msg);
end

% Make the generic copy, Data/vehicleParameters.mat, that later assignments
% and grading read.
% GUARD: this worked example uses the 2013 Toyota Prius. If a student runs
% the example AFTER doing their own HW4, the Prius must not silently
% replace the student's own vehicle. So, while the file name is still the
% example's, an existing generic file with DIFFERENT parameters is left
% alone, with a warning. (A student's own copy of this script uses their
% own file name, so the guard does not apply to it.)
exampleDataFileName = 'vehicleParameters_2013ToyotaPriusFour.mat';
genericFile = fullfile(pwd,'Data','vehicleParameters.mat');
flag_isWorkedExample = strcmp(thisDataFileName, exampleDataFileName);
flag_makeGenericCopy = true;
if flag_isWorkedExample && exist(genericFile,'file')
    % Compare the parameters inside the files, not the files' bytes
    % (saving the same data twice gives different bytes).
    existingParameters = load(genericFile);
    exampleParameters  = load(vehicleParametersFile);
    flag_makeGenericCopy = false;
    if ~isequal(existingParameters, exampleParameters)
        warning('on','backtrace');
        warning(['%s already holds DIFFERENT vehicle parameters, probably your own vehicle from HW4.\n' ...
            'The worked example did NOT replace it with the example Prius.\n' ...
            'To use the example Prius anyway, delete that file and run this script again.'], genericFile);
    end
end

if flag_makeGenericCopy
    [status,msg] = copyfile(vehicleParametersFile,genericFile);
    if 1~=status
        error('Had problem making copy of file... message is: %s\n',msg);
    end
end



%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§
