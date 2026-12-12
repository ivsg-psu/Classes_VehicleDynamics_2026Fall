function [score, report] = fcn_VDCore_checkProjectFolder(parentFolder, folderName, options)
%% fcn_VDCore_checkProjectFolder
% Checks a student's project folder before it is graded or submitted: is
% the folder there, and does it hold at least one MATLAB script (.m) and at
% least one image? The score follows Sean's rule for the final project
% (2026-12-11): full credit needs one of each, so each is worth half.
%
% It also looks for the script and the image the student named. If one is
% not found, it says so, but the score does not change.
%
% FORMAT:
%
%      [score, report] = fcn_VDCore_checkProjectFolder(parentFolder, folderName, ...
%          ScriptName=..., ImageName=..., FigNum=...)
%
% INPUTS:
%
%      parentFolder: the folder the student's folder is in, for example
%      fullfile(pwd,'Assignments','Week15_FinalProject').
%
%      folderName: the student's folder, by name only (not a full path),
%      for example '9000000_FinalProject'.
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      ScriptName: the script the student named. The .m may be left off.
%      Default: '' (not looked for).
%
%      ImageName: the image file the student named, with its extension.
%      Default: '' (not looked for).
%
%      FigNum: if a number, prints what was found and what is missing (no
%      figure is made); -1 skips input checks. Default: [].
%
% OUTPUTS:
%
%      score: 1 if at least one .m file and one image were found, 0.5 if
%      only one of the two kinds was found, 0 if neither was.
%
%      report: a structure with fields
%          FolderPath    - full path of the folder ('' if the name is bad)
%          IsFolderFound - true if the folder is there
%          ScriptFiles   - the .m files found (M-by-1 cell of full paths)
%          ImageFiles    - the images found (M-by-1 cell of full paths)
%          IsScriptFound - true if the script the student named is there
%          IsImageFound  - true if the image the student named is there
%          Problems      - what is missing, in plain words (M-by-1 cell)
%
% Subfolders are searched too. Empty files, and hidden files whose names
% start with a period, are not counted.
%
% DEPENDENCIES:
%
%      fcn_DebugTools_cprintf (only when FigNum is a number)
%
% EXAMPLES:
%
%      See the script: script_test_fcn_VDCore_checkProjectFolder
%      for a full test suite.
%
% This function was written on 2026_12_11 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkProjectFolder
%   % * First write, for Week15_FinalProject (W121)

% TO-DO:
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

arguments
	parentFolder (1,:) char
	folderName = ''
	options.ScriptName = ''
	options.ImageName = ''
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

if flag_check_inputs && ~isfolder(parentFolder)
	error('fcn_VDCore_checkProjectFolder:noParent', 'The assignment folder was not found: %s', parentFolder);
end

flag_do_plots = ~flag_max_speed && ~isempty(options.FigNum);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EDIT HERE: the file types that count as an image
imageExtensions = {'.png','.jpg','.jpeg','.jfif','.gif','.bmp','.tif','.tiff','.webp','.heic','.svg'};
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Main code starts here
% An unanswered menu question is [], which char turns into ''
folderName = strtrim(char(folderName));
scriptName = strtrim(char(options.ScriptName));
imageName  = strtrim(char(options.ImageName));

report = struct('FolderPath','', 'IsFolderFound',false, ...
	'ScriptFiles',{cell(0,1)}, 'ImageFiles',{cell(0,1)}, ...
	'IsScriptFound',false, 'IsImageFound',false, 'Problems',{cell(0,1)});

% The folder must be one name inside parentFolder. A path, or '..', could
% put other folders into the student's submission.
if isempty(folderName)
	report.Problems{end+1,1} = 'No folder name was entered (question 2).';
elseif all(folderName=='.') || any(ismember(folderName, '/\:*?"<>|'))
	report.Problems{end+1,1} = sprintf('"%s" is not a folder name. Enter only the name of the folder, not its full path (question 2).', folderName);
else
	report.FolderPath = fullfile(parentFolder, folderName);
	report.IsFolderFound = isfolder(report.FolderPath);
	if ~report.IsFolderFound
		report.Problems{end+1,1} = sprintf('The folder "%s" was not found. It must be inside this folder: %s', folderName, parentFolder);
	end
end

if report.IsFolderFound
	% List the files, in subfolders too, without empty or hidden ones
	fileList = dir(fullfile(report.FolderPath, '**', '*'));
	fileList = fileList(~[fileList.isdir] & [fileList.bytes]>0 & ~startsWith({fileList.name}, '.'));
	fileNames = {fileList.name}';
	filePaths = fullfile({fileList.folder}', fileNames);
	[~, ~, extensions] = cellfun(@fileparts, fileNames, 'UniformOutput', false);

	isScript = strcmpi(extensions, '.m');
	isImage  = ismember(lower(extensions), imageExtensions);
	report.ScriptFiles = filePaths(isScript);
	report.ImageFiles  = filePaths(isImage);

	if ~any(isScript)
		report.Problems{end+1,1} = 'The folder has no MATLAB script (a file ending in .m).';
	end
	if ~any(isImage)
		report.Problems{end+1,1} = 'The folder has no image (such as a .png, .jpg or .gif file).';
	end

	% The two files the student named
	if ~isempty(scriptName)
		if ~endsWith(scriptName, '.m', 'IgnoreCase', true)
			scriptName = [scriptName '.m'];
		end
		report.IsScriptFound = any(strcmpi(fileNames(isScript), scriptName));
		if ~report.IsScriptFound
			report.Problems{end+1,1} = sprintf('The script named in question 3, "%s", is not in the folder.', scriptName);
		end
	end
	if ~isempty(imageName)
		report.IsImageFound = any(strcmpi(fileNames(isImage), imageName));
		if ~report.IsImageFound
			report.Problems{end+1,1} = sprintf('The image named in question 4, "%s", is not in the folder. Include the ending, such as .png.', imageName);
		end
	end
end

score = 0.5*(~isempty(report.ScriptFiles)) + 0.5*(~isempty(report.ImageFiles));

%% Any plotting?
if flag_do_plots
	fprintf(1,'\nChecking the project folder: %s\n', folderName);
	fprintf(1,'\tMATLAB scripts (.m) found: %d\n', numel(report.ScriptFiles));
	fprintf(1,'\tImages found:              %d\n', numel(report.ImageFiles));
	for ith_problem = 1:numel(report.Problems)
		fcn_DebugTools_cprintf('*Red', '%s\n', ['  PROBLEM: ' report.Problems{ith_problem}]);
	end
end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function
