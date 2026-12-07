function [isInstallOK, problemList, installTable, warningList] = fcn_VDCore_checkInstall(options)
%% fcn_VDCore_checkInstall
% Checks, before a quiz, homework or exam starts, that the course code is
% installed the way script_demo_VDCore leaves it. If anything is wrong it
% prints what is wrong and the fix (run script_demo_VDCore again from the
% start), then stops with an error, before any question is shown.
%
% Why: on 2026-12-02 a student started Exam 2 with an old library still on
% the MATLAB path after a bad install, and one exam question crashed. A
% fresh run of script_demo_VDCore fixed it, but finding that out took
% debugging during the exam (Sean, 2026-12-03 16:01, W082).
%
% What is checked:
%   1. MATLAB is in the repo root (the folder with Utilities and Functions).
%   2. Each library from THIS course folder (Utilities/<Name>_<date> on the
%      path) is on the path in ONE release only.
%   3. A copy of a library from another folder (another course copy or
%      another project the same MATLAB ran) FAILS only when it comes
%      before this course's copy on the path, since MATLAB then uses it.
%      After it, or a library the course does not use, is a WARNING: the
%      check passes and says so in one line.
%   4. Each library in the EDIT HERE list is on the path from this course
%      folder, in at least the listed release.
%   5. Each key function in the EDIT HERE list is found inside this course
%      folder's copy of its library (not a stray copy that hides it).
%   On a FAIL it prints a table (library, needed, from this course folder,
%   from other folders, PASS/WARN/FAIL), each problem, and the other
%   folders, so the one library or folder at fault is easy to find.
%   6. The MATLAB release is at least the EDIT HERE minimum (Sean,
%      2026-12-03 16:11). This is a hard stop; script_demo_VDCore only
%      warns when the release differs from the one the code is tested on.
%
% FORMAT:
%
%      [isInstallOK, problemList, installTable, warningList] = fcn_VDCore_checkInstall( ...
%          RepoRoot=..., PathList=..., WhichFunction=..., FlagStopOnProblem=..., FigNum=...)
%
% INPUTS:
%
%      (none required)
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      RepoRoot: the repo root folder. Default: pwd.
%
%      PathList: FOR TESTS. The MATLAB path as a cell array of folders.
%      Default: the real path, strsplit(path, pathsep).
%
%      WhichFunction: FOR TESTS. A function handle used in place of
%      MATLAB's which, to say where a function is found. Default: @which.
%
%      MatlabRelease: FOR TESTS. The MATLAB release to check, like '2025b'.
%      Default: version('-release'), the release running now.
%
%      FlagStopOnProblem: true (default) prints the problems and stops with
%      an error; false only returns them.
%
%      FigNum: -1 skips the input checks (fast mode). No plots are made.
%      Default: [].
%
% OUTPUTS:
%
%      isInstallOK: true when nothing is wrong.
%
%      problemList: a cell array of text, one line per problem found
%      (empty when nothing is wrong).
%
%      installTable: one row per library, columns Library, Needed,
%      ThisCourseFolder, OtherFolders, Result ('PASS', 'WARN' or 'FAIL').
%
%      warningList: a cell array of text, one line per WARN library.
%
% DEPENDENCIES:
%
%      (none; uses only MATLAB built-in functions, so it works even when a
%      library is missing)
%
% EXAMPLES:
%
%      fcn_VDCore_checkInstall;   % stops with an error if anything is wrong
%
%      See the script: script_test_fcn_VDCore_checkInstall
%      for a full test suite.
%
% This function was written on 2026_12_03 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkInstall
%   % * First write (W082, Q112 A): called by fcn_VDCore_getStudentID, so
%   %   every assignment that asks for the student ID checks the install
%   %   first
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkInstall (B004, Sean 21:55: "The error message
%   implies that EVERY repo is out of date")
%   % * Libraries from other folders on the path (other projects run in
%   %   the same MATLAB) no longer fail the check, unless one comes before
%   %   this course's copy; otherwise a one-line warning
%   % * Key functions must come from THIS course folder's libraries
%   % * On a failure: a table per library (needed, this course folder,
%   %   other folders, PASS/WARN/FAIL), the course folder, the other
%   %   folders, and "restart MATLAB" when other folders are on the path
%   % * New outputs installTable, warningList

% TO-DO:
%
% 2026_12_03 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

arguments
	options.RepoRoot (1,:) char = pwd
	options.PathList = []
	options.WhichFunction = []
	options.MatlabRelease (1,:) char = version('-release')
	options.FlagStopOnProblem (1,1) logical = true
	options.FigNum = []
end

%% Settings (EDIT HERE)
% The oldest MATLAB release the course code runs on. ESTIMATED (Claude,
% 2026-12-03): the code calls functions with Name=Value inputs, which MATLAB
% accepts from R2021a; nothing older than R2025b has been tested
% (script_demo_VDCore, repoSettings.ExpectedRelease). Raise it once a newer
% feature is known to be needed.
minimumMatlabRelease = '2021a';
% Libraries every assignment needs, and the oldest release allowed. A
% release is the date part of the folder name in Utilities, for example
% DebugTools_2026_12_03 or PathClass_v2026_06_01 (a letter after the date,
% as in 2026_11_13d, is a later release the same day). Raise a minimum when
% a fix in that release matters to the students.
minimumReleases = { ...
	'DebugTools',        '2026_12_03'   % Mac internet-check fixes (B001, B002) and the internet monitor
	'VDClass',           '2026_11_13d'
	'PrepareSubmission', '2026_09_18'
	};
% Key functions, and the library each must come from. A copy of one of
% these anywhere else on the path would be used instead of the library's.
keyFunctions = { ...
	'fcn_DebugTools_menuManageSelections',   'DebugTools'
	'fcn_DebugTools_isThisComputerOnline',   'DebugTools'
	'fcn_DebugTools_gradeAnswers',           'DebugTools'
	'fcn_PrepareSubmission_packageAnswers',  'PrepareSubmission'
	'fcn_VD_getStudentVehicle',              'VDClass'
	};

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
	if ~isempty(options.PathList) && ~iscellstr(options.PathList) %#ok<ISCLSTR>
		error('fcn_VDCore_checkInstall:badPathList','PathList must be a cell array of folder names.');
	end
	if ~isempty(options.WhichFunction) && ~isa(options.WhichFunction,'function_handle')
		error('fcn_VDCore_checkInstall:badWhichFunction','WhichFunction must be a function handle.');
	end
end

% Inputs not given: use the real path and the real which
pathList = options.PathList;
if isempty(pathList)
	pathList = strsplit(path, pathsep);
end
whichFunction = options.WhichFunction;
if isempty(whichFunction)
	whichFunction = @which;
end
repoRoot = options.RepoRoot;
thisUtilities = fullfile(repoRoot,'Utilities');

%% Main code starts here
problemList = {};

% 1. MATLAB must be in the repo root
if ~isfolder(thisUtilities) || ~isfolder(fullfile(repoRoot,'Functions'))
	problemList{end+1,1} = sprintf(['MATLAB is not in the course folder (the one holding ' ...
		'"Utilities" and "Functions"). Current folder: %s'], repoRoot);
end

% Find every library folder on the path: ...\Utilities\<Name>_<release>\...
% and where on the path it first appears (MATLAB uses the first copy it finds)
libraryTokens = regexp(pathList, '^(.*)[\\/]Utilities[\\/]([A-Za-z]+)_v?(\d{4}_\d{2}_\d{2}[a-z]?)([\\/]|$)', 'tokens', 'once');
isLibrary = ~cellfun(@isempty, libraryTokens);
libraryPosition = find(isLibrary);
libraryTokens = libraryTokens(isLibrary);
libraryParent = cellfun(@(x) fcn_INTERNAL_cleanFolder(x{1}), libraryTokens, 'UniformOutput', false);
libraryName = cellfun(@(x) x{2}, libraryTokens, 'UniformOutput', false);
libraryRelease = cellfun(@(x) x{3}, libraryTokens, 'UniformOutput', false);
isThisCourse = strcmpi(libraryParent, fcn_INTERNAL_cleanFolder(repoRoot));

% 2-4. One row per library: needed, from this course folder, from other folders
allNames = unique([minimumReleases(:,1)', libraryName]);
numLibraries = numel(allNames);
neededText = repmat({'-'}, numLibraries, 1);
thisText = repmat({'missing'}, numLibraries, 1);
otherText = repmat({'none'}, numLibraries, 1);
resultText = repmat({'PASS'}, numLibraries, 1);
warningList = {};
for ith_name = 1:numLibraries
	thisName = allNames{ith_name};
	isNamed = strcmp(libraryName, thisName);
	thisReleases = unique(libraryRelease(isNamed & isThisCourse));
	otherReleases = unique(libraryRelease(isNamed & ~isThisCourse));
	whereNeeded = find(strcmp(minimumReleases(:,1), thisName), 1);
	reasons = {};
	isWarning = false;
	if ~isempty(whereNeeded)
		neededText{ith_name} = minimumReleases{whereNeeded,2};
	end
	if ~isempty(thisReleases)
		thisText{ith_name} = strjoin(thisReleases, ', ');
	end
	if ~isempty(otherReleases)
		otherText{ith_name} = sprintf('%d folder(s): %s', numel(unique(libraryParent(isNamed & ~isThisCourse))), strjoin(otherReleases, ', '));
	end

	% Missing from this course folder (only a problem when the course needs it)
	if isempty(thisReleases) && ~isempty(whereNeeded)
		reasons{end+1} = 'not on the path from this course folder (not installed, or the path was not set up)'; %#ok<AGROW>
	end
	% Two releases from this course folder: which one is used depends on path order
	if numel(thisReleases) > 1
		reasons{end+1} = sprintf('%d releases from this course folder are on the path (%s)', numel(thisReleases), strjoin(thisReleases, ', ')); %#ok<AGROW>
	end
	% Too old (release names sort as text: 2026_11_13 < 2026_11_13d < 2026_12_03)
	if ~isempty(whereNeeded)
		tooOld = thisReleases(cellfun(@(r) fcn_INTERNAL_isOlder(r, neededText{ith_name}), thisReleases));
		for ith_old = 1:numel(tooOld)
			reasons{end+1} = sprintf('release %s is older than the %s needed', tooOld{ith_old}, neededText{ith_name}); %#ok<AGROW>
		end
	end
	% A copy from another folder that comes BEFORE this course's copy is the
	% one MATLAB uses: a problem. One that comes after is not used for any
	% function the course copy has: a warning only.
	if ~isempty(otherReleases)
		firstThis = min([libraryPosition(isNamed & isThisCourse), Inf]);
		firstOther = min(libraryPosition(isNamed & ~isThisCourse));
		if ~isempty(thisReleases) && firstOther < firstThis
			reasons{end+1} = 'a copy from another folder comes first on the path, so MATLAB uses it instead of this course''s copy'; %#ok<AGROW>
		elseif ~isempty(thisReleases) || isempty(whereNeeded)
			isWarning = true;
		end
	end

	if ~isempty(reasons)
		resultText{ith_name} = 'FAIL';
		for ith_reason = 1:numel(reasons)
			problemList{end+1,1} = sprintf('Library %s: %s.', thisName, reasons{ith_reason}); %#ok<AGROW>
		end
	elseif isWarning
		resultText{ith_name} = 'WARN';
		warningList{end+1,1} = sprintf('Library %s: copies in other folders are on the path, after this course''s copy (or not used by the course).', thisName); %#ok<AGROW>
	end
end
installTable = table(allNames', neededText, thisText, otherText, resultText, ...
	'VariableNames', {'Library','Needed','ThisCourseFolder','OtherFolders','Result'});
otherFolders = unique(libraryParent(~isThisCourse));

% 5. Key functions must come from this course folder's copy of their library
thisUtilitiesPattern = regexptranslate('escape', fcn_INTERNAL_cleanFolder(thisUtilities));
for ith_fcn = 1:size(keyFunctions,1)
	thisFunction = keyFunctions{ith_fcn,1};
	thisLibrary = keyFunctions{ith_fcn,2};
	foundAt = fcn_INTERNAL_cleanFolder(whichFunction(thisFunction));
	if isempty(foundAt)
		problemList{end+1,1} = sprintf('Function %s was not found.', thisFunction); %#ok<AGROW>
	elseif isempty(regexpi(foundAt, ['^' thisUtilitiesPattern '\\' thisLibrary '_v?\d{4}_\d{2}_\d{2}[a-z]?\\'], 'once'))
		problemList{end+1,1} = sprintf('Function %s is a stray copy (%s), not the one in this course folder''s library %s.', thisFunction, foundAt, thisLibrary); %#ok<AGROW>
	end
end

% 6. MATLAB new enough. Releases look like 2021a, 2025b, so they sort as text.
if fcn_INTERNAL_isOlder(lower(options.MatlabRelease), minimumMatlabRelease)
	problemList{end+1,1} = sprintf(['MATLAB R%s is too old for this course code; R%s or newer ' ...
		'is needed (R2025b is the release the code is tested on). Install a newer MATLAB.'], ...
		options.MatlabRelease, minimumMatlabRelease);
end

isInstallOK = isempty(problemList);

%% Report and stop, if asked
if ~isInstallOK && options.FlagStopOnProblem
	fprintf(2,'\nThe course code is not installed correctly on this computer.\n');
	fcn_INTERNAL_printReport(2, repoRoot, installTable, problemList, otherFolders);
	if isempty(otherFolders)
		fixText = '';
	else
		fixText = ['First close MATLAB and open it again: that clears the folders ' ...
			'other projects added to the MATLAB path\n(deleting Utilities or running the demo again does not).\n'];
	end
	fprintf(2,['How to fix: ' fixText 'With the internet ON, go to the course folder, run ' ...
		'script_demo_VDCore from the start,\nthen start this assignment again. ' ...
		'(For an exam: do this BEFORE turning the internet off.)\n' ...
		'If the problem stays, send this message to the instructor.\n\n']);
	error('fcn_VDCore_checkInstall:badInstall', ...
		'Install check failed (%d problem(s)); see the table above. Run script_demo_VDCore from the start.', numel(problemList));
elseif isInstallOK && ~isempty(warningList) && options.FlagStopOnProblem && ~flag_max_speed
	% Nothing wrong, but say so once, briefly
	fprintf(1,['Install check passed. Note: %d other folder(s) on the MATLAB path hold copies of libraries ' ...
		'(%s);\nthey are not used ahead of this course''s copies. Restarting MATLAB clears them.\n'], ...
		numel(otherFolders), strjoin(installTable.Library(strcmp(installTable.Result,'WARN')), ', '));
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

%% Functions follow
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions

%% fcn_INTERNAL_printReport
function fcn_INTERNAL_printReport(fid, repoRoot, installTable, problemList, otherFolders)
% One line per library (needed release, release from this course folder,
% copies elsewhere, PASS/WARN/FAIL), then each problem, then the other
% folders, so one troublesome library or folder can be found at a glance
fprintf(fid,'Course folder: %s\n\n', repoRoot);
fprintf(fid,'  %-20s %-14s %-24s %-38s %s\n', 'Library','Needed','From this course folder','From other folders','Result');
fprintf(fid,'  %-20s %-14s %-24s %-38s %s\n', '-------','------','-----------------------','------------------','------');
for ith_row = 1:height(installTable)
	fprintf(fid,'  %-20s %-14s %-24s %-38s %s\n', installTable.Library{ith_row}, installTable.Needed{ith_row}, ...
		installTable.ThisCourseFolder{ith_row}, installTable.OtherFolders{ith_row}, installTable.Result{ith_row});
end
fprintf(fid,'\nProblems (FAIL):\n');
for ith_problem = 1:numel(problemList)
	fprintf(fid,'  - %s\n', problemList{ith_problem});
end
if ~isempty(otherFolders)
	fprintf(fid,'\nOther folders whose libraries are on the MATLAB path:\n');
	for ith_folder = 1:numel(otherFolders)
		fprintf(fid,'  - %s\n', otherFolders{ith_folder});
	end
end
fprintf(fid,'\n');
end % Ends fcn_INTERNAL_printReport

%% fcn_INTERNAL_isOlder
function flagOlder = fcn_INTERNAL_isOlder(releaseName, minimumName)
% True when releaseName comes before minimumName. Both look like
% 2026_11_13 or 2026_11_13d, so sorting them as text gives release order.
sortedNames = sort({releaseName, minimumName});
flagOlder = ~strcmp(releaseName, minimumName) && strcmp(sortedNames{1}, releaseName);
end % Ends fcn_INTERNAL_isOlder

%% fcn_INTERNAL_cleanFolder
function folderName = fcn_INTERNAL_cleanFolder(folderName)
% Same folder written two ways (slashes, a trailing slash) compares equal
folderName = strrep(folderName, '/', '\');
if endsWith(folderName, '\')
	folderName = folderName(1:end-1);
end
end % Ends fcn_INTERNAL_cleanFolder
