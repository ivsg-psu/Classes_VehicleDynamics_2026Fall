function fcn_VDCore_checkWorkFolder(studentWorkDirectory, workFolderName, options)
%% fcn_VDCore_checkWorkFolder
% Checks, when a student submits a homework, that their work folder was
% named and exists, before anything is packaged. Without this check, a
% blank folder name packages the whole homework folder (the course's
% files and the worked example), and MATLAB started in the wrong folder
% gives a raw "does not exist" error. Here either case stops with a plain
% message saying what to do, and nothing is packaged.
%
% FORMAT:
%
%      fcn_VDCore_checkWorkFolder(studentWorkDirectory, workFolderName, (FigNum=...))
%
% INPUTS:
%
%      studentWorkDirectory: the full path of the student's work folder,
%      as the homework's Submit step builds it, e.g.
%      fullfile(pwd,'Assignments','Week02_HW1_InitialsViaGPS','9000000_HW1')
%
%      workFolderName: the folder name the student gave in the homework
%      (its answer 2), e.g. '9000000_HW1'
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      FigNum: -1 skips the input checks; any other value, or [] (the
%      default), checks the inputs. No figure or printout is made.
%
% OUTPUTS:
%
%      (none: it returns quietly when all is well, and stops with an error
%      that explains the fix when not)
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%      See the script: script_test_fcn_VDCore_checkWorkFolder
%      for a full test suite.
%
% This function was written on 2026_12_16 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkWorkFolder
%   % * First write (W005, candidates 2 and 3 of the pre-Quiz11 survey),
%   %   called by the Submit step of HW1-HW7
%
% 2026_12_20 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkWorkFolder
%   % * Header examples use the made-up student 9000000 (D232), so the
%   %   copy check (fcn_VDCore_checkCopyBatch) passes for 2026Fall (W137)

% TO-DO:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu
% - The quizzes build the same path; use this there too with the shared
%   helpers pass (W003)

arguments
	studentWorkDirectory
	workFolderName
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
	if ~(ischar(studentWorkDirectory) || isStringScalar(studentWorkDirectory))
		error('fcn_VDCore_checkWorkFolder:badInput', 'studentWorkDirectory must be text.');
	end
end

%% Main code starts here

% A blank, missing or "-missing-" name: the student has not given it yet
% (an empty input is tested first: strtrim cannot take one)
if isempty(workFolderName)
	folderNameText = '';
else
	folderNameText = strtrim(char(string(workFolderName)));
end
if isempty(folderNameText) || startsWith(folderNameText,'-')
	error('fcn_VDCore_checkWorkFolder:noFolderName', ...
		['Nothing was submitted: the name of your work folder is missing.\n' ...
		'Answer question 2 with your work folder''s name (for example 7XXXXXX_HW1), then submit again.']);
end

% The folder must exist where the homework expects it
if ~isfolder(studentWorkDirectory)
	error('fcn_VDCore_checkWorkFolder:noFolder', ...
		['Nothing was submitted: your work folder was not found here:\n   %s\n' ...
		'Check that MATLAB''s current folder is the course folder (the one holding Assignments; type pwd to see it),\n' ...
		'and that your work folder sits inside this homework''s folder with exactly the name you gave in question 2.'], ...
		char(studentWorkDirectory));
end

%% Plot the results (for debugging)?
% Nothing to plot or print

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends fcn_VDCore_checkWorkFolder
