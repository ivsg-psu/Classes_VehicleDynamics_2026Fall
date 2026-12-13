function [stampText, stampInfo] = fcn_VDCore_codeStamp(assignmentName, options)
%% fcn_VDCore_codeStamp
% Makes a short label that says WHICH copy of an assignment's code is
% running, so a person looking at the screen can tell two copies apart
% (VDCore W086; Sean, 2026-12-07: "I'm having a really hard time figuring
% out which code release I'm interacting with when using the menu system.
% All versions look the same").
%
% The label has two parts:
%   - the folder the code runs from (the repo folder's name, for example
%     VDCore or 2026Fall);
%   - a code ID: the first 6 characters of a SHA-256 hash of every P-code
%     file (.p) of the assignment's folder and of the repo's Functions
%     folder. Two copies show the same code ID exactly when their P-code is
%     the same, byte for byte. Any rebuilt .p gives a new code ID. (File
%     dates are not used: copying and git change them when the code has
%     not changed.)
% Example: "build 3fa9c1, folder 2026Fall". The label says "build", not
% "code", so a student does not take it for something to type (D198).
%
% Only .p files count, because a .p beside a .m is what MATLAB runs. So
% VDCore and the semester repo give the same code ID when the semester
% repo has the same P-code, even though VDCore also holds the .m sources.
%
% FORMAT:
%
%      [stampText, stampInfo] = fcn_VDCore_codeStamp(assignmentName, ...
%          RepoRoot=..., FigNum=...)
%
% INPUTS:
%
%      assignmentName: the assignment's name, for example 'Week10_Exam2'.
%      Its folder is Assignments/<assignmentName> (or the one folder in
%      Assignments whose name ends with it).
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      RepoRoot: the repo folder. Default: the current folder (assignments
%      run from the repo root).
%
%      FigNum: if a number, prints the label (no figure is made); -1 skips
%      input checks. Default: [].
%
% OUTPUTS:
%
%      stampText: the label, for example
%      'build 3fa9c1, folder 2026Fall'. It holds no backslash,
%      percent sign or quote, so it can go into menu commands.
%
%      stampInfo: a structure with fields CodeID (6 characters), FullHash
%      (64 characters), NumFiles, RepoName, RepoRoot, AssignmentFolder,
%      FileNames (cell array, relative to RepoRoot, in the order hashed).
%
% DEPENDENCIES:
%
%      fcn_VDCore_hashPassword (SHA-256, with Salt '')
%
% EXAMPLES:
%
%      See the script: script_test_fcn_VDCore_codeStamp
%      for a full test suite.
%
% This function was written on 2026_12_07 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_codeStamp
%   % * First write (VDCore W086)
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_codeStamp (D198)
%   % * The label says "build" in place of "code", and no longer the number
%   %   of P-files (still in stampInfo.NumFiles)

% TO-DO:
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu
% - (none yet)

arguments
	assignmentName (1,:) char
	options.RepoRoot (1,:) char = pwd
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
	if ~isfolder(options.RepoRoot)
		error('fcn_VDCore_codeStamp:noRepo','RepoRoot is not a folder: %s', options.RepoRoot);
	end
end

%% Main code starts here

repoRoot = options.RepoRoot;
[~, repoName, repoExtension] = fileparts(regexprep(repoRoot,'[\\/]+$',''));
repoName = cat(2, repoName, repoExtension);

% The assignment's folder: an exact match first, else the one folder whose
% name ends with the assignment's name
assignmentFolder = fullfile(repoRoot,'Assignments',assignmentName);
if ~isfolder(assignmentFolder)
	candidates = dir(fullfile(repoRoot,'Assignments',cat(2,'*',assignmentName)));
	candidates = candidates([candidates.isdir]);
	if isscalar(candidates)
		assignmentFolder = fullfile(candidates.folder, candidates.name);
	else
		assignmentFolder = '';
	end
end

% The P-code files: the assignment folder's, then Functions', each sorted
% by name so the order (and so the hash) does not depend on the computer
fileNames = {};
foldersToHash = {assignmentFolder, fullfile(repoRoot,'Functions')};
for ith_folder = 1:numel(foldersToHash)
	if isempty(foldersToHash{ith_folder}) || ~isfolder(foldersToHash{ith_folder})
		continue
	end
	listing = dir(fullfile(foldersToHash{ith_folder},'*.p'));
	listing = listing(~[listing.isdir]);
	[~, sortOrder] = sort(lower({listing.name}));
	for ith_file = sortOrder
		fileNames{end+1,1} = fullfile(listing(ith_file).folder, listing(ith_file).name); %#ok<AGROW>
	end
end

% One hash per file (its name and its bytes), then one hash of them all.
% Names are relative to the repo, with / as separator, so the same files
% give the same ID on Windows, Mac and Linux.
fileHashes = cell(numel(fileNames),1);
relativeNames = cell(numel(fileNames),1);
for ith_file = 1:numel(fileNames)
	relativeNames{ith_file} = strrep(fileNames{ith_file}(numel(repoRoot)+2:end), '\', '/');
	fileID = fopen(fileNames{ith_file},'r');
	fileBytes = fread(fileID, Inf, '*uint8')';
	fclose(fileID);
	fileHashes{ith_file} = fcn_VDCore_hashPassword( ...
		cat(2, relativeNames{ith_file}, '|', reshape(dec2hex(fileBytes,2)',1,[])), Salt='');
end
if isempty(fileHashes)
	fullHash = repmat('0',1,64);
else
	fullHash = fcn_VDCore_hashPassword(strjoin(fileHashes', ';'), Salt='');
end

stampInfo = struct();
stampInfo.CodeID = lower(fullHash(1:6));
stampInfo.FullHash = lower(fullHash);
stampInfo.NumFiles = numel(fileNames);
stampInfo.RepoName = repoName;
stampInfo.RepoRoot = repoRoot;
stampInfo.AssignmentFolder = assignmentFolder;
stampInfo.FileNames = relativeNames;

% The label: no backslash, percent sign or quote (menus pass it through
% sprintf and eval)
safeRepoName = regexprep(repoName, '[\\%''"]', '_');
stampText = sprintf('build %s, folder %s', stampInfo.CodeID, safeRepoName);

%% Plot the results (for debugging)?
flag_do_plots = ~isempty(options.FigNum) && ~flag_max_speed;
if flag_do_plots
	fprintf(1,'%s: %s\n', assignmentName, stampText);
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends fcn_VDCore_codeStamp
