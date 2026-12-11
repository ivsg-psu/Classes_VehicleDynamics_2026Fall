function [selections, bannerText] = fcn_VDCore_addMenuBanner(selections, assignmentName, options)
%% fcn_VDCore_addMenuBanner
% Puts one line at the top of an assignment's menu that says which
% assignment it is and WHICH copy of its code is running, for example
%     ME 452 Week10_Quiz28_LuGreModel | code 3fa9c1 (12 P-files), folder 2026Fall
% so a person looking at the screen (a student, a TA, Sean) can tell two
% copies or releases apart. It is the same banner Exam 2 already shows
% (fcn_VDCore_buildExamFromFeeders, W086), made available to every menu
% assignment (W096; Sean, 2026-12-08: "it would help on all the
% menu-based assignments to have a version number, just like we did with
% Exam 1").
%
% The code part comes from fcn_VDCore_codeStamp: a short hash of the
% assignment's P-code and the repo's Functions P-code. Any rebuilt .p gives
% a new code ID, so the line changes exactly when the code does.
%
% The line goes in the menu's header (selections(1).MenuHeader, DebugTools
% 2026_12_07 or later), which is redrawn with every screen. Lines already
% in MenuHeader stay, below the banner. With an older DebugTools (no
% header) the banner is printed before each redraw instead.
%
% FORMAT:
%
%      [selections, bannerText] = fcn_VDCore_addMenuBanner(selections, ...
%          assignmentName, RepoRoot=..., FigNum=...)
%
% INPUTS:
%
%      selections: the menu's structure array, as built by the assignment
%      script (at least one element).
%
%      assignmentName: the assignment folder's name, for example
%      'Week10_Quiz28_LuGreModel'.
%
%      (OPTIONAL INPUTS, as Name=Value)
%
%      RepoRoot: the repo folder. Default: the folder above this
%      function's Functions folder, so it works from any current folder.
%
%      FigNum: if a number, prints the banner (no figure is made); -1
%      skips input checks. Default: [].
%
% OUTPUTS:
%
%      selections: the same structure, with the banner as the first line
%      of selections(1).MenuHeader (or, with an older DebugTools, a
%      disp(...) command first in selections(1).FunctionPreMenu).
%
%      bannerText: the banner line. It holds no backslash, percent sign
%      or quote, so it is safe inside menu commands.
%
% DEPENDENCIES:
%
%      fcn_VDCore_codeStamp
%
% EXAMPLES:
%
%      See the script: script_test_fcn_VDCore_addMenuBanner
%      for a full test suite.
%
% This function was written on 2026_12_09 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_addMenuBanner
%   % * First write (W096)

% TO-DO:
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu
% - Exam 2's builder could call this too, so the banner is written in one
%   place only (it keeps its own copy, which adds the exam version).

arguments
	selections struct
	assignmentName (1,:) char
	options.RepoRoot (1,:) char = ''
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

if isempty(options.RepoRoot)
	options.RepoRoot = fileparts(fileparts(mfilename('fullpath')));
end

if flag_check_inputs
	if isempty(selections)
		error('fcn_VDCore_addMenuBanner:noSelections', 'selections must have at least one element.');
	end
	if isempty(strtrim(assignmentName))
		error('fcn_VDCore_addMenuBanner:noName', 'assignmentName must not be empty.');
	end
end

flag_do_plots = ~flag_max_speed && ~isempty(options.FigNum);

%% Main code starts here
% The code stamp; if it cannot be made, the banner still names the
% assignment (a menu must never fail because of its banner)
try
	stampText = fcn_VDCore_codeStamp(assignmentName, RepoRoot=options.RepoRoot, FigNum=-1);
catch
	stampText = 'code ID not available';
end
bannerText = sprintf('ME 452 %s | %s', assignmentName, stampText);
bannerText = regexprep(bannerText, '[\\%''"]', '_');

if fcn_INTERNAL_menuHasHeader
	oldHeader = {};
	if isfield(selections, 'MenuHeader') && ~isempty(selections(1).MenuHeader)
		oldHeader = cellstr(selections(1).MenuHeader);
		oldHeader = oldHeader(:)';
		% Opening the same menu twice must not stack two banners
		oldHeader = oldHeader(~startsWith(oldHeader, 'ME 452 '));
	end
	selections(1).MenuHeader = [{bannerText}, oldHeader];
else
	bannerCommand = sprintf('disp(''%s'');', bannerText);
	oldCommands = {};
	if isfield(selections, 'FunctionPreMenu') && ~isempty(selections(1).FunctionPreMenu)
		oldCommands = cellstr(selections(1).FunctionPreMenu);
		oldCommands = oldCommands(:);
	end
	selections(1).FunctionPreMenu = [{bannerCommand}; oldCommands];
end

%% Any plotting?
if flag_do_plots
	fprintf(1,'Menu banner: %s\n', bannerText);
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

%% fcn_INTERNAL_menuHasHeader
% True when the menu on the path takes header lines (MenuHeader). The
% DebugTools release that added them (2026_12_07, its W023) also gave the
% menu a third output (screens), so the number of outputs tells them apart.
% (Same test as in fcn_VDCore_buildExamFromFeeders.)
function flagHasHeader = fcn_INTERNAL_menuHasHeader
try
	flagHasHeader = abs(nargout('fcn_DebugTools_menuManageSelections')) >= 3;
catch
	flagHasHeader = false;
end
end % Ends fcn_INTERNAL_menuHasHeader
