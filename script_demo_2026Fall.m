%% Introduction to and Purpose of the Code
% This is the explanation of the code that can be found by running
%
%       script_demo_2026Fall.m
%
% This is a script to demonstrate the functions within the 2026Fall code
% library. This code repo is typically located at:
%
%   https://github.com/ivsg-psu/Classes_VehicleDynamics_2026Fall
%
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu
%
% IVSG template: main demo v1.2 (2026-11-29)
%
% The purpose of the code is deploy content - assignments, presentations,
% documents, codes - in support of the Penn State Vehicle Dynamics course.
%
% Of note: main assignments are in "p-code" form - not editable. These are
% maintained by Dr. Brennan in the VDCore library which only he has access.

% REVISION HISTORY:
%
% 2026_08_24 by Sean Brennan, sbrennan@psu.edu
% - First edit of the repo from the 2026 Spring template
% - In script_demo_2026Fall.m
%   % * Deleted repeat calls to PathPlanning_GeomTools_GeomClassLibrary
%
% 2026_09_04 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall.m
%   % * Added a function to automatically find the next unfinished
%   %   % assignment and run it.
%
% 2026_09_15 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall.m
%   % * In fcn_INTERNAL_checkIfStudentAlreadyDidAssignment, added verbose
%   %   % outputs so we can directly see what scripts were checked
%
% 2026_09_28 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall.m
%   % * Added script_Week04_HW3_RungeKuttaKinematics to assignment list
%
% 2026_09_29 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall.m
%   % * Added VehicleSimulations_ChassisModels_VDClass library
%
% 2026_10_06 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall.m
%   % * Added quizzes up to 11
%
% 2026_10_12 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Set flag to avoid repeated library installs
%   % * Now checks if computer is online before attempting installs
%   % * Add more verbose outputs if installs not proceeding as expected
%
% 2026_10_12b by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Fixed incorrect dependency order issue
%
% 2026_11_04 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Added HW4 assignment (vehicle parameters)
%
% 2026_11_06 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Added script_Week05_Quiz13_AccelerationComponents
%
% 2026_11_07 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Activated script_Week05_Quiz12_Sideslip
%   % * Added script_Week06_Quiz15_EquationsOfMotion
%   % * Added script_Week06_Quiz16_ModelAnalysis
%
% 2026_11_09 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Fixed bug in HW4 where wrong directory was being submitted
%   % * Added HW5 on Automated Parking
%
% 2026_11_13 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * added Week07_HW6_BicycleModelDynamics assignment
% - In script_Week06_Quiz16_ModelAnalysis
%   % * Fixed the StudentID issue
% - In fcn_fillSelections_Week06_Quiz16_ModelAnalysis
%   % * Fixed incorrect function call due to renaming in core VD library
%   % * fcn_VD_fill2DOFBicycleModelStateSpace is old
%   % * fcn_VD_st2dofStateSpace is new
%
% 2026_11_13 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Major changes to installer code so that it will work offline
%
% 2026_11_16 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Added Week07_Quiz17_ExperimentalMeasurement to assignment list
%   % * Input bug fixes in many other files
%
% 2026_11_16 by Sean Brennan, sbrennan@psu.edu
% - In Installer
%   % * Updated to latest autoInstaller
%
% 2026_11_17 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Added Week07_Quiz18_HigherOrderDynamics
%   % * Added Week08_Quiz19_ModelFreeDrivingControllers
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_2026Fall
%   % * Moved to IVSG template v1.2: settings this repo changes are in
%   %   % the "EDIT HERE" sections near the top; the install code is the
%   %   % verbatim "IVSG BOOTSTRAP" block at the end of this file, which
%   %   % adds the dependency list printed before installing
%   % * Short name VDCore (was VD2026, which no function read): the
%   %   % environment flags are now MATLABFLAG_VDCORE_...
%   % * Header updated from 2026Spring to 2026Fall
% - Removed Functions/script_Week07_HW6_BicycleModelDynamics.p, an older
%   % copy of the one in Assignments/Week07_HW6_BicycleModelDynamics
% - README rewritten for students
%
% 2026_12_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_2026Fall
%   % * Exam mode (the "else" branch, used when the first "if 1==1" in the
%   %   % run order is changed to "if 1==0") now runs Week10_Exam2 instead of
%   %   % Week06_EXAM1. The gate stays in quiz mode for now.
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_2026Fall
%   % * The run order lists script_Week00_Testing_Internet (an optional
%   %   % internet test) as done, in quiz and exam mode, so students see
%   %   % its name; it is never run automatically (W080)
%   % * Removed a repeated "run the script" block at the end of the run
%   %   % order: the chosen assignment ran a second time after it
%   %   % finished (Q116)
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_2026Fall
%   % * After the install, fcn_VDCore_cleanPath takes off the path other
%   %   % copies of the course's libraries (W088, D131)
%   % * Quiz mode runs Week10_Quiz26_MagicTireModel,
%   %   % Week10_Quiz27_FrictionSimilarity and Week10_Quiz28_LuGreModel
%   %   % after Quiz25 (W018, D136)
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_2026Fall
%   % * Quiz mode runs Week10_Quiz29_LuGreModel (renamed from Quiz28 so
%   %   % quiz numbers match lesson numbers; Q192 B)
%   % * Quiz mode runs Week11_Quiz30_EngineModels after Quiz29 (W018)
%   % * Run order switched back from exam mode to quiz mode (if 1==1),
%   %   % so quizzes run after Exam 2
%   % * Quiz mode runs Week11_Quiz31_WeightTransfer after Quiz30 (W018)
%   % * Quiz mode runs Week12_Quiz32_BrakingStability after Quiz31
%   %   % (W018, 2026-12-11)
%   % * Quiz mode runs Week13_Quiz33_AntiLockBraking after Quiz32
%   %   % (W018, 2026-12-11)
%   % * Exam mode prints a red "EXAM MODE" line, so a switch left in
%   %   % exam mode after an exam is seen at the next run (W115)
%   % * Quiz mode runs Week15_FinalProject last, after every quiz
%   %   % (W121, 2026-12-11)
%   % * Quiz mode runs Week13_Quiz34_SuspensionKinematics after Quiz33
%   %   % (W018, 2026-12-12)
%   % * The path clean-up is now DebugTools' own, with a one-line report
%   %   % (2026-12-12)
%   % * Quiz mode runs Week15_QuizItDepends after Quiz34 (W123, 2026-12-12)
%   % * Exam mode (if 1==0) for Exam 3: it runs Week15_Exam3 instead of
%   %   % Week10_Exam2 (W111, 2026-12-12). Switch back to quiz mode after
%   %   % the last Exam 3 sitting
%
% 2026_12_20 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_2026Fall
%   % * Run order switched back from exam mode to quiz mode (if 1==1)
%   %   % after the last Exam 3 sitting and final grades (Q254 B, W137)

% TO-DO:
% - 2026_08_24 by Sean Brennan, sbrennan@psu.edu
%   % * Finish editing day-to-day presentations


%% Make sure we are running out of root directory
st = dbstack;
thisFile = which(st(1).file);
[filepath,~,~] = fileparts(thisFile);
cd(filepath);

%% Settings for this repo (EDIT HERE)
% Everything a repo changes is in this section. The bootstrap block at the
% end of this file reads these settings; it must not be edited.

% Short name used in function names (fcn_VDCore_...) and environment flags
% (MATLABFLAG_VDCORE_...). Semester repos use VDCore, the name of the
% course core repo they are built from, so it does not change each term.
repoSettings.RepoShortName = 'VDCore';

% The MATLAB release this code is tested on. Users on another release are
% warned at install.
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path, with all their
% subfolders
repoSettings.ProjectFolders = {'Functions','Data','Assignments','Submissions'};

% Class repos only: set to true to create the Submissions and StudentWork
% folders. Folders go on the path only if listed in ProjectFolders above
% (for example 'Assignments' or 'Submissions')
repoSettings.FlagClassRepo = true;

% Dependencies: the GitHub repos this repo needs. DebugTools is always
% installed first, even if not listed. Each dependency takes five lines.
% This repo must never list itself.
repoSettings.DependencyURLs = {};
repoSettings.DependencySubfolders = {};
repoSettings.DependencyInstallRootNames = {};
repoSettings.DependencySubdependencyRootNames = {};

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'PathClass';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath';
repoSettings.DependencySubfolders{ithRepo} = {''};
repoSettings.DependencyInstallRootNames{ithRepo} = 'GetUserInputPath';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'PlotRoad';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/Classes_Grading_PrepareSubmission';
repoSettings.DependencySubfolders{ithRepo} = {''};
repoSettings.DependencyInstallRootNames{ithRepo} = 'PrepareSubmission';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'GeometryClass';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass';
repoSettings.DependencySubfolders{ithRepo} = {'Functions'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'GPSClass';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/VehicleSimulations_ChassisModels_VDClass';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'VDClass';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps';
repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'BreakDataIntoLaps';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)


%% Settings for installed libraries (EDIT HERE)
% PlotRoad settings, switched on because this repo plots with PlotRoad.

% PlotRoad: the "center" of the ENU coordinate system for all plotting
% functions (here, the Test Track base station)
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE','40.86368573');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE','-77.83592832');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE','344.189');

% PlotRoad: shifts in latitude and longitude that align MATLAB's geoplot
% images with true positions (the images are very slightly off at the
% Test Track)
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT','-0.0000008');
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON','0.0000054');


%% START OF STANDARD INSTALLER CODE %%%%%%%%%
% Only the two flag names below carry the repo's short name.

%%% Clear paths and folders, if needed
if 1==1
	clear flag_VDCore_Folders_Initialized
end

if 1==0
	fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
	% Resets all paths to factory default
	restoredefaultpath;
end


% Do we need to set up the work space?
if ~exist('flag_VDCore_Folders_Initialized','var') || 0==flag_VDCore_Folders_Initialized
	fcn_INTERNAL_setupWorkspace(repoSettings);
	flag_VDCore_Folders_Initialized = 1;
else
	fprintf(1,'Skipping installs as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%

%% Clean the MATLAB path (W088, D131)
% MATLAB keeps, for the whole session, every folder other projects put on
% the path; a same-named function there could run instead of this course's.
% This takes off the path, for this session only, every folder of another
% repo and any folder holding functions named like the course's, and says
% so. MATLAB's own folders are never touched and the path is never saved.
% How much is printed: Report="oneLine" (one line), "summary" (three
% lines, with the reasons), "everyFolder" or "none".
try
	fcn_DebugTools_cleanPath(Report="oneLine");
catch
	% A DebugTools older than 2026_12_12 has no Report option (a computer
	% that was offline at the install): use the course's own clean-up
	removedFolders = fcn_VDCore_cleanPath(FlagVerbose=false);
	fprintf(1,'Path clean-up: %d folders taken off. Restarting MATLAB restores the usual path.\n', numel(removedFolders));
	clear removedFolders
end


%% Check if repo is ready for release
% Slow: runs every test script in the repo. Use before a release only.
if 1==0
	figNum = 999999;
	repoShortName = ['_' repoSettings.RepoShortName '_'];
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the codes for the Fall 2026 Vehicle Dynamics class!')
fprintf(1,'Press any key to continue to the open assignments.\n');
pause;

scriptToRun = ''; % Assume an empty script to start

fprintf(1,'Checking which scripts need to run:\n');

% Week00_Testing_Internet: an optional internet test, never run
% automatically. It is listed (as done) so students see its name, and so a
% run shows at once that this version of the demo is installed.
fprintf(1,'Optional test, listed as done           : ');
fcn_DebugTools_cprintf('Blue',' script_Week00_Testing_Internet \n');

if 1==1 % 1==1: quiz mode; 1==0: exam mode (runs the exam branch below). Quiz mode since 2026-12-20 (after Exam 3 and final grades).
	% Run Week01_Quiz01_Intro?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week01_Quiz01_Intro',false);

	% Run Week01_Quiz02_WhatIsAVehicle?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week01_Quiz02_WhatIsAVehicle',false);

	% Run Week01_Quiz03_Syllabus?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week01_Quiz03_Syllabus',false);

	% Run Week02_Quiz04_NumericalSimICs?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week02_Quiz04_NumericalSimICs',false);

	% Run Week02_Quiz05_NumericalSimDeltaTs?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week02_Quiz05_NumericalSimDeltaTs',false);

	% Run script_Week02_HW1_InitialsViaGPS?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week02_HW1_InitialsViaGPS',false);

	% Run Week03_Quiz06_CoordinateSystemX?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week03_Quiz06_CoordinateSystemX',false);

	% Run Week03_Quiz07_CoordinateSystemRotations?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week03_Quiz07_CoordinateSystemRotations',false);

	% Run Week03_HW2_RungeKuttaEngine?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week03_HW2_RungeKuttaEngine',false);

	% Run Week04_HW3_RungeKuttaKinematics?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week04_HW3_RungeKuttaKinematics',false);

	% Run Week04_Quiz08_AckermanSteeringAngle?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week04_Quiz08_AckermanSteeringAngle',false);

	% Run Week04_Quiz09_HighSpeedSteadyState?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week04_Quiz09_HighSpeedSteadyState',false);

	% Run Week04_Quiz10_UndersteerCurves?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week04_Quiz10_UndersteerCurves',false);

	% Run Week04_Quiz11_CriticalSpeedQuestions?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week04_Quiz11_CriticalSpeedQuestions',true);

	% Run Week05_Quiz12_Sideslip?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week05_Quiz12_Sideslip',true);

	% Run Week05_HW4_VehicleParameters?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week05_HW4_VehicleParameters',true);

	% Run Week05_Quiz13_AccelerationComponents?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week05_Quiz13_AccelerationComponents',true);

	% Run Week06_Quiz15_EquationsOfMotion?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week06_Quiz15_EquationsOfMotion',true);

	% Run Week06_Quiz16_ModelAnalysis?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week06_Quiz16_ModelAnalysis',true);

	% Run Week06_HW5_AutomatedParking?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week06_HW5_AutomatedParking',true);

	% Run Week07_HW6_BicycleModelDynamics?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week07_HW6_BicycleModelDynamics',true);

	% Run Week07_Quiz17_ExperimentalMeasurement?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week07_Quiz17_ExperimentalMeasurement',true);

	% Run Week07_Quiz18_HigherOrderDynamics?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week07_Quiz18_HigherOrderDynamics',true);
	
	% Run Week08_Quiz19_ModelFreeDrivingControllers?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week08_Quiz19_ModelFreeDrivingControllers',true);

	% Run Week09_Quiz23_TirePropertiesGeometry?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week09_Quiz23_TirePropertiesGeometry',true);

	% Run Week09_Quiz24_TirePropertiesForceGeneration?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week09_Quiz24_TirePropertiesForceGeneration',true);

	% Run Week09_Quiz25_TirePropertiesCamber?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week09_Quiz25_TirePropertiesCamber',true);

	% Run Week10_Quiz26_MagicTireModel?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week10_Quiz26_MagicTireModel',true);

	% Run Week10_Quiz27_FrictionSimilarity?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week10_Quiz27_FrictionSimilarity',true);

	% Run Week10_Quiz29_LuGreModel? (was Quiz28 until 2026-12-10)
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week10_Quiz29_LuGreModel',true);

	% Run Week11_Quiz30_EngineModels?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week11_Quiz30_EngineModels',true);

	% Run Week11_Quiz31_WeightTransfer?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week11_Quiz31_WeightTransfer',true);

	% Run Week12_Quiz32_BrakingStability?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week12_Quiz32_BrakingStability',true);

	% Run Week13_Quiz33_AntiLockBraking?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week13_Quiz33_AntiLockBraking',true);

	% Run Week13_Quiz34_SuspensionKinematics?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week13_Quiz34_SuspensionKinematics',true);

	% Run Week15_QuizItDepends?
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week15_QuizItDepends',true);

	% Run Week15_FinalProject? (keep this one last: new quizzes go above it,
	% so that an unfinished project never holds up a quiz)
    scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week15_FinalProject',true);

else
	% This section only for exams: change the "if 1==1" above to "if 1==0"
	% to skip the quizzes and go straight to the exam.

	% Say plainly that the demo is in exam mode, so a switch left in exam
	% mode after an exam is seen at the next run (W115; it was missed
	% after Exam 2).
	fcn_DebugTools_cprintf('Red','\nEXAM MODE: this demo runs only the exam; quizzes and homework are skipped.\n');

	% % Run Week06_EXAM1? (Quiz 14)
	% scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week06_EXAM1',true);

	% % Run Week10_Exam2?
	% scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week10_Exam2',true);

	% Run Week15_Exam3?
	scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,'Week15_Exam3',true);
end



if ~isempty(scriptToRun)
	fprintf(1,'\nIt appears that the following script needs to run: \n%s\n',scriptToRun);
	fprintf(1,'Press any key to continue to the script.\n');
	pause;
	run(scriptToRun);
else
	fprintf(1,['\nAll caught up! No unsubmitted assignments were found. \n\n' ...
		'If you wish to re-run a particular script, type the script name in the command line (when >> appears). \n' ...
		'Do not double-click the script - this will not work.\n']);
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

%% function fcn_INTERNAL_checkIfStudentAlreadyDidAssignment
function scriptToRun = fcn_INTERNAL_checkIfStudentAlreadyDidAssignment(scriptToRun,scriptToCheck,flagNeedToCheck)
dataForThisScript = fullfile(pwd,'Data',sprintf('answersSoFar_%s.mat',scriptToCheck));
scriptToRunName = sprintf('script_%s',scriptToCheck);

if flagNeedToCheck
	fprintf(1,'Checking if this assignment is complete: ');
	fcn_DebugTools_cprintf('Blue',sprintf(' %s ',scriptToRunName));
	if isempty(scriptToRun) && ~exist(dataForThisScript,'file')
		scriptToRun = scriptToRunName;
		fprintf(1,'<-- data file not found. Need to run the script.\n');
	end
	if isempty(scriptToRun) && exist(dataForThisScript,'file')
		load(dataForThisScript,'answers');
		if ~any(strcmp(answers,'SUBMITTED'))
			scriptToRun = scriptToRunName;
			fprintf(1,'<-- data file found but not yet submitted. Need to run the script.\n');
		else
			fprintf(1,'<-- data file found and assignment submitted. Assignment is done!\n');
		end
	else
		fprintf(' (need to submit prior assignment first)\n');
	end
else
	fprintf(1,'Skipping assignment as it is past due  : ');
	fcn_DebugTools_cprintf('Blue',sprintf(' %s \n',scriptToRunName));
end
end

%% IVSG BOOTSTRAP v1.2 (2026-11-29) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copy this block verbatim from Errata_MATLAB_Templates. Do not edit it:
% everything a repo changes is in "Settings for this repo (EDIT HERE)" at
% the top of this file. A newer version of this block is copied over the
% whole block, from BEGIN to END.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

%% function fcn_INTERNAL_checkForPriorDebugInstall
function [flag_previousInstallFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallRepos, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_addSubdirectoriesToPath = [];
func_handle_autoInstallRepos  = [];
func_handle_isThisComputerOnline  = [];

% Navigate to the Utilities directory
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	dirCommand = fullfile(utilitiesFolderSearch,'DebugTools*.');
	debugsInstalled = dir(dirCommand);

	% Were any DebugTools installs found?
	if ~isempty(debugsInstalled)
		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(debugsInstalled(end).folder,debugsInstalled(end).name,'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create a function handles
		func_handle_addSubdirectoriesToPath = @fcn_DebugTools_addSubdirectoriesToPath;
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;
		func_handle_isThisComputerOnline = @fcn_DebugTools_isThisComputerOnline;

		% Return to the root directory
		cd(currentFolder);
	end
end
end % Ends fcn_INTERNAL_checkForPriorDebugInstall


%% function fcn_INTERNAL_checkForAutoinstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForAutoinstall

flag_previousInstallFound = false;

% Navigate to the Utilities directory
autoinstallFolderSearch = fullfile(pwd,'Installer');
if exist(autoinstallFolderSearch,'dir')
	flag_previousInstallFound = true;% Set flag to indicate it was found
	currentFolder = pwd; % Save the current folder
	cd(autoinstallFolderSearch); % Move into the Installer folder
	func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos; % Create function handle
	cd(currentFolder); % Return to the root directory
end
end % fcn_INTERNAL_checkForAutoinstall

%% fcn_INTERNAL_setupWorkspace
function fcn_INTERNAL_setupWorkspace(repoSettings)

%% Install dependencies
% The repos to install are listed in repoSettings (see "Settings for this
% repo (EDIT HERE)" at the top of the demo script). Note that DebugTools
% is always installed automatically, first, even if not listed.
dependencyURLs = repoSettings.DependencyURLs;
dependencySubfolders = repoSettings.DependencySubfolders;
dependencyInstallRootName = repoSettings.DependencyInstallRootNames;
dependencySubdependencyRootNames = repoSettings.DependencySubdependencyRootNames;

% Collect all the dependencies together in one list, and print them
directDependencies = {};
indirectDependencies = {};
for jth_repo = 1:length(dependencyURLs)
	directDependencies = unique([directDependencies; dependencyInstallRootName{jth_repo}], 'stable');
	indirectDependencies = unique([indirectDependencies; dependencySubdependencyRootNames{jth_repo}(:)], 'stable');
end
indirectDependencies = unique([indirectDependencies; directDependencies]);

fprintf(1,'This %s repo has the following direct dependencies:\n',repoSettings.RepoShortName);
if isempty(directDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', directDependencies{:});
end
fprintf(1,'This %s repo has the following indirect dependencies:\n',repoSettings.RepoShortName);
if isempty(indirectDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', indirectDependencies{:});
end

% Check if prior installs exist
[flag_previousDebugFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallReposDebug, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall;
[flag_previousAutoinstallFound, func_handle_autoInstallReposAutoinstall] = fcn_INTERNAL_checkForAutoinstall;

if ~flag_previousDebugFound && ~flag_previousAutoinstallFound
	error('Installers are missing. Irrecoverable error!');
else
	% Decide which autoInstaller to use, defaulting to the most recent
	% one
	if flag_previousDebugFound
		func_handle_autoInstallRepos = func_handle_autoInstallReposDebug;
	else
		func_handle_autoInstallRepos = func_handle_autoInstallReposAutoinstall;
	end
end

% Check if online?
if flag_previousDebugFound
	flag_isOnline = func_handle_isThisComputerOnline();
else
	flag_isOnline = true; % Default to assuming online
end

% If computer is offline, install folders manually
if ~flag_isOnline
	fprintf(1,'This computer appears to be offline. The code will be run with libraries that are already installed. However, any updates to these libraries including bug fixes may be missed. Use code with caution.\n');
	fprintf(1,'Press any key to continue.\n');
	% pause;

	if ~flag_previousDebugFound
		error('Computer appears offline and no prior installs found of debug folders. A prior install of this folder is needed to proceed. Quitting.');
	end
	pathToSearch = fullfile(pwd,'Utilities');
	subfolders = dir(pathToSearch);
	subfolders = subfolders([subfolders.isdir]);
	namedSubfolders = subfolders(~ismember({subfolders.name},{'.','..'}));
	existingFolderNameList = {namedSubfolders.name}';

	dependencyInstallRootName = [{'DebugTools'},dependencyInstallRootName(:)']';
	dependencySubfolders      = [{{'Functions','Data'}},dependencySubfolders(:)']';
	% Add each locally available dependency to the MATLAB path
	for ith_repo = 1:length(dependencyInstallRootName)
		thisRootName = dependencyInstallRootName{ith_repo};

		if ~any(contains(existingFolderNameList,thisRootName))
			error('A required dependency, named %s, was not found among the packages already installed in the Utilities folder. A prior install of this folder is needed to proceed. Quitting.',thisRootName);
		else
			folderIndexToAdd = find(contains(existingFolderNameList,thisRootName),1);
		end

		fprintf(1,'\tAdding already installed library to the path: %s\n',namedSubfolders(folderIndexToAdd).name);
		thisFolderRoot = fullfile(namedSubfolders(folderIndexToAdd).folder,namedSubfolders(folderIndexToAdd).name);
		func_handle_addSubdirectoriesToPath(thisFolderRoot,dependencySubfolders{ith_repo});
	end

else
	% Clear prior global variable flags
	clear global FLAG_*

	% Call the function to do the install
	func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end

%% Class repos only: create the Submissions and StudentWork folders
% Done before the path is set, so that Submissions exists when it is added
if repoSettings.FlagClassRepo
	if ~exist(fullfile(pwd,'Submissions'),'dir')
		mkdir('Submissions');
	end
	if ~exist(fullfile(pwd,'StudentWork'),'dir')
		mkdir('StudentWork');
	end
end

% Add this repo's folders to the path. ProjectFolders is the only list of
% folders put on the path, including class folders such as Assignments
this_project_folders = repoSettings.ProjectFolders;
fprintf(1,'\tAdding this project folders to the path: \n');
for ith_folder = 1:length(this_project_folders)
	thisFolder = this_project_folders{ith_folder};
	fprintf(1,'\t\tAdding subfolder: %s\n',thisFolder);
end
fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)


%% Set environment flags for input checking in this library
% These are values to set if we want to check inputs or do debugging
upperName = upper(repoSettings.RepoShortName);
setenv(sprintf('MATLABFLAG_%s_FLAG_CHECK_INPUTS',upperName),'1');
setenv(sprintf('MATLABFLAG_%s_FLAG_DO_DEBUG',upperName),'0');


%% Set up warnings
thisVersion = version('-release');
thisVersionYear = str2double(thisVersion(1:4));
expectedRelease = repoSettings.ExpectedRelease;
expectedYear = str2double(expectedRelease(1:4));

% Confirm that this is the expected release
if ~strcmpi(thisVersion,expectedRelease)

	% Save current backtrace state, turn it off, issue the warning, then restore
	saved = warning("query","backtrace");
	warning("off","backtrace");
	if thisVersionYear<expectedYear
		warning('Expected MATLAB release %s, but found older release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Many errors may be introduced by using an older MATLAB version.\n Users of out-of-date versions are far more likely to face additional challenges in running this code.\n');
	else
		warning('Expected MATLAB release %s, but found release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Other versions have not been tested yet but should work.\nPlease report any code discrepancies so that the code can remain up-to-date!\n');
	end
	warning(saved);
	fprintf(1,'Press any key to continue.\n');
	pause;
end

thisPath = pwd;

% Confirm that path contains no spaces
if contains(thisPath,' ')
	warning('A space character was found in the working path: %s. Spaces in file names and paths can cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please consider installing the code into a folder that has no spaces.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end

% Confirm that path contains no minus signs
if contains(thisPath,'-')
	warning('A minus character was found in the working path: %s. Minus signs in file names and paths will cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please re-install the code into a folder that has no minus signs in the path name.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end


end % Ends fcn_INTERNAL_setupWorkspace

%% IVSG BOOTSTRAP v1.2 (2026-11-29) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
