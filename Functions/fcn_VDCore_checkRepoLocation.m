function [isInSyncedFolder, syncService] = fcn_VDCore_checkRepoLocation(folderToCheck, options)
%% fcn_VDCore_checkRepoLocation
% Checks that the course repo is NOT inside a cloud-synced folder
% (OneDrive, Dropbox, Google Drive, iCloud Drive, Box), and says so on the
% screen. A synced folder keeps touching the repo's files, so git shows
% nearly every file as changed and updates fail (seen with two students
% in Exam 3 section 2, 2026-12-14; Sean: "all OneDrive "touches" on files
% seemed to show up as changes ... cloning locally into new folders that
% were well outside of OneDrive backup ... fixed it").
%
% How it decides: a folder is synced if any folder in its path is named
% like a sync service's folder (for example "OneDrive - The Pennsylvania
% State University", "Dropbox", "Google Drive", "iCloudDrive"), or if it
% lies inside the OneDrive folder that Windows names in the environment
% variables OneDrive, OneDriveCommercial or OneDriveConsumer.
%
% Students: in MATLAB, make your 2026Fall folder the current folder, then
% type:
%      addpath(fullfile(pwd,'Functions')); fcn_VDCore_checkRepoLocation
%
% FORMAT:
%
%      [isInSyncedFolder, syncService] = fcn_VDCore_checkRepoLocation( ...
%          (folderToCheck), SyncedRoots=..., FigNum=...)
%
% INPUTS:
%
%      (OPTIONAL INPUTS)
%
%      folderToCheck: the folder to check. Default: the repo holding this
%      file (the folder above Functions), wherever MATLAB's current folder
%      is.
%
%      SyncedRoots: folders known to be synced (cell array of char).
%      Default: the folders in the environment variables OneDrive,
%      OneDriveCommercial and OneDriveConsumer (empty ones left out).
%      Given only by tests.
%
%      FigNum: -1 checks quietly (no message, no input checks); any other
%      value, or [] (the default), prints the result. No figure is made:
%      the message is what this function is for.
%
% OUTPUTS:
%
%      isInSyncedFolder: true if the folder is inside a synced folder.
%
%      syncService: the service found ('OneDrive', 'Dropbox',
%      'Google Drive', 'iCloud Drive' or 'Box'), or '' if none.
%
% DEPENDENCIES:
%
%      (none: it must run before the course libraries are installed)
%
% EXAMPLES:
%
%      See the script: script_test_fcn_VDCore_checkRepoLocation
%      for a full test suite.
%
% This function was written on 2026_12_14 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkRepoLocation
%   % * First write (Q239 B), after two students' repos inside OneDrive
%   %   failed in Exam 3 section 2

% TO-DO:
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu
% - Call it from script_demo_2026Fall and script_demo_VDCore, so every
%   run warns (after the last Exam 3 sitting)

arguments
	folderToCheck (1,:) char = ''
	options.SyncedRoots cell = {}
	options.FigNum = []
end

%% Debugging and Input checks
flag_max_speed = isequal(options.FigNum,-1);
flag_check_inputs = 1;
flag_do_debug = 0;
if ~flag_max_speed
	MATLABFLAG_VDCORE_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_VDCORE_FLAG_CHECK_INPUTS");
	MATLABFLAG_VDCORE_FLAG_DO_DEBUG = getenv("MATLABFLAG_VDCORE_FLAG_DO_DEBUG");
	if ~isempty(MATLABFLAG_VDCORE_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_VDCORE_FLAG_DO_DEBUG)
		flag_do_debug = str2double(MATLABFLAG_VDCORE_FLAG_DO_DEBUG);
		flag_check_inputs = str2double(MATLABFLAG_VDCORE_FLAG_CHECK_INPUTS);
	end
else
	flag_check_inputs = 0;
end

if flag_do_debug
	st = dbstack; %#ok<*UNRCH>
	fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

if flag_check_inputs
	if ~all(cellfun(@ischar, options.SyncedRoots))
		error('fcn_VDCore_checkRepoLocation:badRoots','SyncedRoots must be a cell array of folder names (char).');
	end
end

%% Main code starts here

% The default folder: the repo holding this file (this file is in
% <repo>\Functions)
if isempty(folderToCheck)
	folderToCheck = fileparts(fileparts(mfilename('fullpath')));
end

% The synced folders Windows names (OneDrive only; empty on Mac and Linux)
syncedRoots = options.SyncedRoots;
if isempty(syncedRoots)
	syncedRoots = {getenv('OneDrive'), getenv('OneDriveCommercial'), getenv('OneDriveConsumer')};
end
syncedRoots = syncedRoots(~cellfun(@isempty, syncedRoots));

% Each sync service and the names its folders have. Matched against whole
% folder names in the path (so a folder named "Toolbox" is not "Box").
% Mac keeps OneDrive and others under Library/CloudStorage, and iCloud
% under "Mobile Documents".
serviceNames = {'OneDrive', 'Dropbox', 'Google Drive', 'iCloud Drive', 'Box'};
servicePatterns = { ...
	'^OneDrive([ -].*)?$', ...
	'^Dropbox( \(.*\))?$', ...
	'^(Google ?Drive|My Drive|GoogleDrive-.*)$', ...
	'^(iCloud ?Drive.*|Mobile Documents|com~apple~CloudDocs)$', ...
	'^(Box|Box Sync|Box-Box)$'};

isInSyncedFolder = false;
syncService = '';

% 1. A folder in the path named like a sync service's folder
pathParts = regexp(folderToCheck, '[\\/]+', 'split');
for ith_service = 1:numel(serviceNames)
	if any(~cellfun(@isempty, regexpi(pathParts, servicePatterns{ith_service}, 'once')))
		isInSyncedFolder = true;
		syncService = serviceNames{ith_service};
		break
	end
end

% 2. Inside a OneDrive folder that Windows names (it may have been renamed)
if ~isInSyncedFolder
	normalizedFolder = lower(strrep(cat(2, folderToCheck, filesep), '/', '\'));
	for ith_root = 1:numel(syncedRoots)
		normalizedRoot = lower(strrep(cat(2, regexprep(syncedRoots{ith_root}, '[\\/]+$', ''), filesep), '/', '\'));
		if startsWith(normalizedFolder, normalizedRoot)
			isInSyncedFolder = true;
			syncService = 'OneDrive';
			break
		end
	end
end

%% Plot the results (for debugging)?
% No figure: the printed message is the result a student reads
flag_do_plots = ~flag_max_speed;
if flag_do_plots
	if isInSyncedFolder
		% fprintf to 2 shows red in the MATLAB Command Window
		fprintf(2, ['\nPROBLEM: this course repo is inside a %s folder:\n   %s\n' ...
			'A synced folder makes git show nearly every file as changed, and updates fail.\n' ...
			'Fix: clone a fresh copy of the repo into a folder outside %s,\n' ...
			'for example C:\\Users\\<you>\\GitHub\\ (Windows) or ~/GitHub/ (Mac),\n' ...
			'and use that copy from now on. Only SUBMISSION zip files go into OneDrive.\n\n'], ...
			syncService, folderToCheck, syncService);
	else
		fprintf(1, 'OK: this course repo is not inside OneDrive or another synced folder:\n   %s\n', folderToCheck);
	end
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

% Typed without a semicolon and without outputs (as students type it):
% return nothing, so MATLAB does not add "ans = logical 0" after the message
if nargout == 0
	clear isInSyncedFolder syncService
end

end % Ends fcn_VDCore_checkRepoLocation
