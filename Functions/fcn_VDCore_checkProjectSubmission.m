function [isReady, report] = fcn_VDCore_checkProjectSubmission(zipName, options)
% fcn_VDCore_checkProjectSubmission
% Checks a final project SUBMISSION zip the way the instructor will open
% it: on another computer, with only what is inside the zip. Run it after
% Submit, before copying the zip to OneDrive. It:
%   1. opens the zip and checks that the script and the image named in the
%      menu are inside it;
%   2. looks through your code for things that work on your computer but
%      not on another one:
%        - paths written out in full (C:\Users\..., /Users/..., OneDrive),
%        - data files the code names (.mat, .csv, .xlsx, ...) that are not
%          in the zip (for example a partner's vehicle file),
%        - functions your script calls that live outside your project
%          folder (for example in another assignment's folder);
%   3. if you agree (or RunScript=true), unpacks the zip into a temporary
%      folder and runs your script from there, with your own project folder
%      taken off the path, so a file missing from the zip shows up as an
%      error. Lines such as "clear all" and "close all" are commented out
%      in that temporary copy only. The temporary folder is removed after.
%      The run is timed;
%   4. looks for your name, email or author lines in file names and code
%      (projects are graded without names; your 7-digit number is fine);
%   5. lists lines that wait for a person (input, ginput, dialogs, pause
%      with no time), since the instructor runs projects unattended;
%   6. adds SUBMISSION_CHECK.txt to the zip (run time, waits for a person,
%      problems found), so the instructor knows before running it.
% Your project folder is never changed; the zip changes only by that label.
%
% FORMAT:
%
%      [isReady, report] = fcn_VDCore_checkProjectSubmission((zipName), ...
%          (RunScript=...))
%
% INPUTS:
%
%      (OPTIONAL INPUTS)
%
%      zipName: the SUBMISSION zip to check. Default: the newest
%      Submissions/SUBMISSION_Week15_FinalProject_*.zip in this repo.
%
%      RunScript: true runs the script without asking, false never runs
%      it, [] asks. Default: [].
%
%      LabelZip: true adds SUBMISSION_CHECK.txt to the zip: when it was
%      checked, how long the script took, lines that wait for a person,
%      and the problems found, so the instructor knows before running it.
%      Nothing else in the zip changes. Default: true.
%
%      NamesToFind: FOR TESTS, names to look for in place of the ones found
%      on this computer (the Windows user name and git's user.name). Not
%      saved anywhere. Default: {} (found on this computer).
%
%      CheckRoot: FOR TESTS, the folder in which the temporary copy is
%      made. Default: StudentWork/zz_submissionCheck in this repo.
%
% OUTPUTS:
%
%      isReady: true when no problem was found.
%
%      report: a structure with the zip, the script and image found, and
%      the lists Problems and Warnings (cell arrays of text).
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%      % After Submit, from the repo's top folder:
%      fcn_VDCore_checkProjectSubmission
%
%      See also the script: script_test_fcn_VDCore_checkProjectSubmission
%
% Written by: sbrennan@psu.edu, drafted with Claude
% 2026_12_18

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_VDCore_checkProjectSubmission
%   % * First write (W144, Q284 A): the student-side twin of the final
%   %   project grader's checks, for students who resubmit; each problem
%   %   says which file to copy from where to where (Sean, 2:19 PM)
%   % * Records the run time and lines that wait for a person, and labels
%   %   the zip with SUBMISSION_CHECK.txt (Sean, 2:22 PM)
%   % * Finds your name in file names and code (the Windows user name and
%   %   git's user.name), emails, and author lines (Sean, 3:26 PM: a
%   %   script was named after its author)
%   % * The label is added by building a new zip and swapping it in, so
%   %   a check stopped part way never damages the student's zip (8:46 PM)

% TO-DO:
% - 2026_12_18 by Sean Brennan, sbrennan@psu.edu
%   % * Share the checks with the grader in one function, if both stay

arguments
	zipName (1,:) char = ''
	options.RunScript = []
	options.CheckRoot (1,:) char = ''
	options.LabelZip (1,1) logical = true
	options.NamesToFind cell = {}
end

repoRoot = fileparts(fileparts(mfilename('fullpath')));
report = struct('ZipFile', '', 'ScriptFile', '', 'ImageFile', '', 'Problems', {{}}, 'Warnings', {{}}, ...
	'NeedsPerson', {{}}, 'RunResult', 'not run', 'RunSeconds', NaN);
isReady = false;

%% Which zip
if isempty(zipName)
	zipList = dir(fullfile(repoRoot, 'Submissions', 'SUBMISSION_Week15_FinalProject_*.zip'));
	if isempty(zipList)
		fprintf(1,'No SUBMISSION_Week15_FinalProject_*.zip found in %s.\nUse Submit in the final project menu first.\n', fullfile(repoRoot,'Submissions'));
		report.Problems{end+1} = 'no submission zip found';
		return
	end
	[~, newest] = max([zipList.datenum]);
	zipName = fullfile(zipList(newest).folder, zipList(newest).name);
end
assert(isfile(zipName), 'No such file: %s', zipName);
report.ZipFile = zipName;
fprintf(1,'\nChecking %s\nas the instructor will open it (only what is inside the zip) ...\n', zipName);

%% Unpack into a temporary folder inside this repo
% Inside the repo, so code that looks upward for the repo's top folder
% (Data, Utilities) works as it will for the instructor
checkRoot = options.CheckRoot;
if isempty(checkRoot)
	checkRoot = fullfile(repoRoot, 'StudentWork', 'zz_submissionCheck');
end
if ~isfolder(checkRoot)
	mkdir(checkRoot);
end
checkFolder = tempname(checkRoot);
mkdir(checkFolder);
removeCheck = onCleanup(@() fcn_INTERNAL_removeFolder(checkFolder));
unzip(zipName, checkFolder);

%% 1. The script and the image named in the menu
originalFolder = '';
answerFile = dir(fullfile(checkFolder, '**', 'localVariables.mat'));
scriptName = '';
imageName = '';
if isempty(answerFile)
	report.Problems{end+1} = 'The zip has no localVariables.mat: make the zip with Submit in the final project menu.';
else
	loaded = load(fullfile(answerFile(1).folder, answerFile(1).name));
	if isfield(loaded, 'answers')
		scriptName = fcn_INTERNAL_answerText(loaded.answers, 3);
		imageName = fcn_INTERNAL_answerText(loaded.answers, 4);
	end
	if isfield(loaded, 'studentWorkDirectory')
		originalFolder = char(loaded.studentWorkDirectory);
	end
end
mList = dir(fullfile(checkFolder, '**', '*.m'));
mFiles = fullfile({mList.folder}, {mList.name});
if isempty(scriptName)
	report.Problems{end+1} = 'No script is named in the menu (question 3).';
else
	isScript = strcmpi({mList.name}, scriptName) | strcmpi({mList.name}, [scriptName '.m']);
	if any(isScript)
		report.ScriptFile = mFiles{find(isScript, 1)};
	else
		report.Problems{end+1} = sprintf('The script named in the menu (%s) is not in the zip.', scriptName);
	end
end
if isempty(imageName)
	report.Problems{end+1} = 'No image is named in the menu (question 4).';
else
	imageList = dir(fullfile(checkFolder, '**', imageName));
	if isempty(imageList)
		report.Problems{end+1} = sprintf('The image named in the menu (%s) is not in the zip.', imageName);
	else
		report.ImageFile = fullfile(imageList(1).folder, imageList(1).name);
	end
end
if isempty(report.ScriptFile)
	projectFolder = checkFolder;
else
	projectFolder = fileparts(report.ScriptFile);
end

%% 2. Code that works only on your computer
allFiles = dir(fullfile(checkFolder, '**', '*'));
fileNamesInZip = {allFiles(~[allFiles.isdir]).name};
courseFiles = {'vehicleParameters_2013ToyotaPriusFour.mat'};   % the instructor has these
studentFiles = fcn_INTERNAL_studentCode(mFiles);
namedData = {};
% Lines that wait for a person: typed input, mouse clicks, dialogs, a
% pause with no time (it waits for a key)
% (input and menu count only with a prompt in quotes: a variable named
% input, read as input(:,1), is fine)
interactionPattern = ['\<(input|menu)\s*\(\s*[''"]|\<(ginput|inputdlg|questdlg|listdlg|uigetfile|uiputfile|uiwait|uiconfirm)\s*\(' ...
	'|\<(keyboard|waitforbuttonpress)\>|\<pause\s*(;|,|$|\(\s*\))'];
for ith_file = 1:numel(studentFiles)
	for ith_line = 1:numel(studentFiles(ith_file).Lines)
		textAndCode = fcn_INTERNAL_withoutComment(char(studentFiles(ith_file).Lines(ith_line)));
		codeOnly = regexprep(textAndCode, '(?<![\w)\]}.''])''([^'']|'''')*''|"([^"]|"")*"', '''''');
		if ~isempty(regexp(codeOnly, interactionPattern, 'once'))
			report.NeedsPerson{end+1} = sprintf('%s, line %d: %s', studentFiles(ith_file).File, ith_line, strtrim(char(studentFiles(ith_file).Lines(ith_line))));
		end
		fullPath = regexp(textAndCode,'[''"](([A-Za-z]:[\\/]|/Users/|/home/)[^''"]*|[^''"]*OneDrive[^''"]*)[''"]', 'tokens', 'once');
		if ~isempty(fullPath)
			[~, pathName, pathExt] = fileparts(fullPath{1});
			report.Problems{end+1} = [sprintf('%s, line %d: the path\n       %s\n     is written out in full. It exists only on your computer, so this line fails on the instructor''s.\n', ...
				studentFiles(ith_file).File, ith_line, fullPath{1}) ...
				fcn_INTERNAL_copyAdvice([pathName pathExt], fullPath{1}, originalFolder) ...
				sprintf('\n     Then change the line to use the script''s own folder:\n       fullfile(fileparts(mfilename(''fullpath'')), ''%s%s'')', pathName, pathExt)];
			continue   % the file in that path is covered by this advice
		end
		if ~isempty(regexp(textAndCode, '\<(save|saveas|exportgraphics|exportapp|print|imwrite|writetable|writematrix|writecell|csvwrite|xlswrite|fopen\s*\(.*[''"][wa]\+?[''"])\s*\(?', 'once'))
			continue   % a file the script writes, not one it needs
		end
		found = regexp(textAndCode, '[A-Za-z0-9_\-]+\.(mat|csv|xlsx|xls|txt|json|png|jpg|jpeg)\>', 'match');
		for ith = 1:numel(found)
			namedData(end+1,:) = {found{ith}, studentFiles(ith_file).File, ith_line}; %#ok<AGROW>
		end
	end
end
for ith = 1:size(namedData,1)
	name = namedData{ith,1};
	if ~any(strcmpi(fileNamesInZip, name)) && ~any(strcmpi(courseFiles, name))
		report.Problems{end+1} = [sprintf('%s, line %d: uses %s, which is not in the zip.\n', namedData{ith,2}, namedData{ith,3}, name) ...
			fcn_INTERNAL_copyAdvice(name, fcn_INTERNAL_findOnComputer(name, repoRoot), originalFolder) ...
			sprintf('\n     Then load it from the script''s own folder, so it works on any computer:\n       load(fullfile(fileparts(mfilename(''fullpath'')), ''%s''))', name)];
	end
end

% Functions called from outside the project folder
if ~isempty(report.ScriptFile)
	oldPath = path;
	restorePath = onCleanup(@() path(oldPath));
	fcn_INTERNAL_removeFromPath(originalFolder);
	addpath(genpath(projectFolder), '-begin');
	try
		neededFiles = matlab.codetools.requiredFilesAndProducts(report.ScriptFile);
	catch
		neededFiles = {};
	end
	for ith = 1:numel(neededFiles)
		[~, name, ext] = fileparts(neededFiles{ith});
		isCode = any(strcmpi(ext, {'.m','.p','.mlx'})) || startsWith(ext, '.mex');
		if isCode && fcn_INTERNAL_isOutsideFile(neededFiles{ith}, checkFolder, repoRoot)   % data files are checked above
			report.Problems{end+1} = [sprintf('Your script calls %s%s, which is outside your project folder, so it is not in the zip.\n', name, ext) ...
				fcn_INTERNAL_copyAdvice([name ext], neededFiles{ith}, originalFolder)];
		end
	end
	clear restorePath
end

% Your name: projects are graded without names (file names, code and
% comments); your 7-digit folder number is all the instructor needs
% (Sean, 2026-12-18 3:26 PM: a script was named after its author)
nameParts = fcn_INTERNAL_namesToFind(options.NamesToFind, repoRoot);
courseAuthors = {'sbrennan@psu.edu', 'sean brennan'};   % the course's own author lines are fine
for ith = 1:numel(fileNamesInZip)
	hit = fcn_INTERNAL_findNames(fileNamesInZip{ith}, nameParts);
	if ~isempty(hit)
		report.Problems{end+1} = sprintf(['The file name %s seems to hold your name ("%s"). Projects are graded without names.\n' ...
			'     FIX: rename it in your project folder, without your name (for example script_myProject.m);\n' ...
			'     if it is your script, also change question 3 of the menu to the new name. Then Submit again.'], fileNamesInZip{ith}, strjoin(hit, '", "'));
	end
end
for ith_file = 1:numel(studentFiles)
	for ith_line = 1:numel(studentFiles(ith_file).Lines)
		lineText = char(studentFiles(ith_file).Lines(ith_line));
		if contains(lower(lineText), courseAuthors)
			continue   % the course's own author lines, kept from a copied example
		end
		hit = fcn_INTERNAL_findNames(lineText, nameParts);
		isAuthorLine = ~isempty(regexpi(lineText, ['%.*(\<(written\s+by|author|created\s+by|student\s+name|my\s+name)\s*:?\s*[A-Za-z]' ...
			'|\d{4}_\d{2}_\d{2}\s+by\s+[A-Za-z])'], 'once')) ...
			&& isempty(regexp(lineText, '\<\d{7}\>', 'once'));
		hasEmail = ~isempty(regexp(lineText, '[\w.\-]+@[\w\-]+\.[\w.]+', 'once'));
		if ~isempty(hit) || isAuthorLine || hasEmail
			report.Problems{end+1} = sprintf(['%s, line %d may hold your name or email:\n       %s\n' ...
				'     FIX: remove it from that line (your 7-digit folder number may stay), then Submit again.'], ...
				studentFiles(ith_file).File, ith_line, strtrim(lineText));
		end
	end
end
report.Problems = unique(report.Problems, 'stable');
if ~isempty(report.NeedsPerson)
	report.Warnings{end+1} = sprintf(['Your project waits for a person at %d line(s):\n       %s\n' ...
		'     The instructor runs many projects one after another, so it should run start to finish on its own.\n' ...
		'     FIX: replace each with a fixed value (for example  speed = 20;  instead of  speed = input(''Speed? '');),\n' ...
		'     or put them behind a switch at the top of your script:  flagAskUser = false;  then  if flagAskUser, ... end'], ...
		numel(report.NeedsPerson), strjoin(report.NeedsPerson, sprintf('\n       ')));
end

%% 3. Run the script from the zip's copy
runScript = options.RunScript;
if isempty(report.ScriptFile) || (isempty(runScript) && ~usejava('desktop'))
	runScript = false;   % no script, or no one to answer (a hidden test run)
elseif isempty(runScript)
	reply = input(sprintf('\nRun %s from the zip''s copy now, to be sure it works there? It takes as long as your script does. [Y]/n: ', scriptName), 's');
	runScript = ~strcmpi(strtrim(reply), 'n');
end
if runScript
	removed = fcn_INTERNAL_commentOutRisky(mFiles);
	for ith = 1:numel(removed)
		report.Warnings{end+1} = sprintf('Commented out in the temporary copy only: %s', removed{ith});
	end
	oldPath = path;
	oldFolder = pwd;
	restoreAll = onCleanup(@() fcn_INTERNAL_restore(oldPath, oldFolder));
	fcn_INTERNAL_removeFromPath(originalFolder);
	addpath(genpath(projectFolder), '-begin');
	fprintf(1,'\nRunning %s from the zip''s copy ...\n', scriptName);
	runTimer = tic;
	try
		fcn_INTERNAL_sandbox(report.ScriptFile);
		report.RunResult = 'OK';
		report.RunSeconds = toc(runTimer);
	catch ME
		report.RunSeconds = toc(runTimer);
		report.RunResult = 'ERROR';
		report.Problems{end+1} = sprintf('Running the zip''s copy stopped with: %s', ME.message);
		if contains(ME.message, {'Unable to find','not found','No such file','Undefined function'})
			report.Problems{end+1} = 'That usually means a file your project needs is not in the zip: copy it into your project folder, then submit again.';
		end
	end
	clear restoreAll
	if report.RunSeconds > 60
		report.Warnings{end+1} = sprintf(['Your script took %.1f minutes to run (including any time waiting for you). That is fine,\n' ...
			'     but say so at the top of your script, so the instructor knows to wait:  %% Run time: about %.0f minutes'], ...
			report.RunSeconds/60, ceil(report.RunSeconds/60));
	end
end

%% Label the zip with what was found (run time, waits for a person)
if options.LabelZip
	fcn_INTERNAL_labelZip(zipName, checkRoot, report);
end

%% Report
isReady = isempty(report.Problems);
fprintf(1,'\n----- Submission check -----\n');
fprintf(1,'Script: %s   Image: %s   Run from the zip: %s\n', fcn_INTERNAL_orNone(report.ScriptFile, checkFolder), ...
	fcn_INTERNAL_orNone(report.ImageFile, checkFolder), report.RunResult);
for ith = 1:numel(report.Warnings)
	fprintf(1,'  Note: %s\n', report.Warnings{ith});
end
if isReady
	fprintf(1,'No problems found. Copy the zip to the OneDrive folder shared with you.\n');
else
	fprintf(1,'PROBLEMS FOUND (%d). Fix them in your project folder, Submit again, then check again:\n', numel(report.Problems));
	for ith = 1:numel(report.Problems)
		fprintf(1,'  %d. %s\n', ith, report.Problems{ith});
	end
end

end % Ends main function


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_sandbox
% Your script runs here, in its own workspace
function fcn_INTERNAL_sandbox(scriptFile__)
run(scriptFile__);
end % Ends fcn_INTERNAL_sandbox

%% fcn_INTERNAL_answerText
function textOut = fcn_INTERNAL_answerText(answers, index)
textOut = '';
if iscell(answers) && numel(answers) >= index && (ischar(answers{index}) || isstring(answers{index}))
	textOut = strtrim(char(answers{index}));
	if startsWith(textOut, '-')
		textOut = '';
	end
end
end % Ends fcn_INTERNAL_answerText

%% fcn_INTERNAL_studentCode
% Your own code: every .m file except copies of the course's installer and
% libraries, with any bootstrap or installer block left out (line numbers
% stay the same)
function studentFiles = fcn_INTERNAL_studentCode(mFiles)
studentFiles = struct('File',{},'Lines',{});
for ith_file = 1:numel(mFiles)
	[folderName, shortName, ext] = fileparts(mFiles{ith_file});
	if startsWith(shortName, 'fcn_DebugTools_') || ~isempty(regexp(folderName, '[\\/](Installer|Utilities)([\\/]|$)', 'once'))
		continue
	end
	codeLines = splitlines(string(fileread(mFiles{ith_file})));
	inBlock = false;
	for ith_line = 1:numel(codeLines)
		code = char(codeLines(ith_line));
		if ~isempty(regexp(code, 'IVSG BOOTSTRAP.*BEGIN|START OF STANDARD INSTALLER CODE', 'once'))
			inBlock = true;
		elseif ~isempty(regexp(code, 'IVSG BOOTSTRAP.*END|END OF STANDARD INSTALLER CODE', 'once'))
			inBlock = false;
			codeLines(ith_line) = "";
		end
		if inBlock
			codeLines(ith_line) = "";
		end
	end
	studentFiles(end+1) = struct('File', [shortName ext], 'Lines', codeLines); %#ok<AGROW>
end
end % Ends fcn_INTERNAL_studentCode

%% fcn_INTERNAL_withoutComment
% A line without its comment; a % inside quotes is kept. A quote right
% after a name, a number or a closing bracket is a transpose.
function textAndCode = fcn_INTERNAL_withoutComment(code)
stringPattern = '(?<![\w)\]}.''])''([^'']|'''')*''|"([^"]|"")*"';
[stringStarts, stringEnds] = regexp(code, stringPattern);
textAndCode = code;
for ith = 1:numel(code)
	if code(ith) == '%' && ~any(ith >= stringStarts & ith <= stringEnds)
		textAndCode = code(1:ith-1);
		return
	end
end
end % Ends fcn_INTERNAL_withoutComment

%% fcn_INTERNAL_commentOutRisky
% Lines that would clear or close more than your own script's work are
% commented out in the temporary copy
function removed = fcn_INTERNAL_commentOutRisky(mFiles)
removed = {};
riskyPattern = '\<clear\s+(all|functions|classes|global)\>|\<close\s+all\>|\<clc\>|\<(restoredefaultpath|savepath)\>|\<(exit|quit)\s*(;|,|$|\()';
for ith_file = 1:numel(mFiles)
	[folderName, shortName, ext] = fileparts(mFiles{ith_file});
	if startsWith(shortName, 'fcn_DebugTools_') || ~isempty(regexp(folderName, '[\\/](Installer|Utilities)([\\/]|$)', 'once'))
		continue
	end
	codeLines = splitlines(string(fileread(mFiles{ith_file})));
	changed = false;
	for ith_line = 1:numel(codeLines)
		code = char(codeLines(ith_line));
		codeOnly = regexprep(fcn_INTERNAL_withoutComment(code), '(?<![\w)\]}.''])''([^'']|'''')*''|"([^"]|"")*"', '''''');
		if ~isempty(regexp(codeOnly, riskyPattern, 'once'))
			codeLines(ith_line) = "% [removed for this check] " + codeLines(ith_line);
			removed{end+1} = sprintf('%s, line %d: %s', [shortName ext], ith_line, strtrim(code)); %#ok<AGROW>
			changed = true;
		end
	end
	if changed
		fid = fopen(mFiles{ith_file}, 'w');
		fprintf(fid, '%s\n', codeLines);
		fclose(fid);
	end
end
end % Ends fcn_INTERNAL_commentOutRisky

%% fcn_INTERNAL_namesToFind
% Lower-case parts (3 letters or more) of names this computer knows for
% you: the Windows user name and the name git uses for your commits.
% Common words (user, owner, student, ...) are left out. Nothing is saved.
function nameParts = fcn_INTERNAL_namesToFind(givenNames, repoRoot)
names = givenNames;
if isempty(names)
	names = {getenv('USERNAME'), getenv('USER')};
	try
		[status, gitName] = system(sprintf('git -C "%s" config user.name', repoRoot));
		if status == 0
			names{end+1} = strtrim(gitName);
		end
	catch
		% no git on this computer's path: the Windows name is used alone
	end
end
nameParts = {};
for ith = 1:numel(names)
	% "JaneDoe", "jane.doe", "Jane Doe" -> jane, doe
	pieces = regexp(regexprep(char(names{ith}), '([a-z])([A-Z])', '$1 $2'), '[A-Za-z]+', 'match');
	nameParts = [nameParts lower(pieces)]; %#ok<AGROW>
end
commonWords = {'user','users','owner','admin','administrator','student','guest','home','test','class', ...
	'matlab','project','final','script','data','vehicle','vehicles','system','systems','group','intelligent', ...
	'computer','laptop','desktop','default','windows','engineering','psu','penn','state','prof','professor'};
nameParts = unique(nameParts(strlength(nameParts) >= 3 & ~ismember(nameParts, commonWords)));
end % Ends fcn_INTERNAL_namesToFind

%% fcn_INTERNAL_findNames
% The name parts found in a text. A part of 4 letters or more counts
% anywhere ("JaneDoeProject" holds "jane"); a 3-letter part only as a
% whole word, so "doe" is found in "Jane Doe" or "JaneDoe" but not in
% "does".
function hit = fcn_INTERNAL_findNames(text, nameParts)
lowerText = lower(char(text));
words = regexp(regexprep(char(text), '([a-z])([A-Z])', '$1 $2'), '[A-Za-z]+', 'match');
isHit = false(size(nameParts));
for ith = 1:numel(nameParts)
	if strlength(nameParts{ith}) >= 4
		isHit(ith) = contains(lowerText, nameParts{ith});
	else
		isHit(ith) = any(strcmpi(words, nameParts{ith}));
	end
end
hit = nameParts(isHit);
end % Ends fcn_INTERNAL_findNames

%% fcn_INTERNAL_labelZip
% Rebuilds the zip from a fresh, untouched unpacking plus
% SUBMISSION_CHECK.txt (an older label is replaced)
function fcn_INTERNAL_labelZip(zipName, checkRoot, report)
labelFolder = tempname(checkRoot);
mkdir(labelFolder);
removeLabel = onCleanup(@() fcn_INTERNAL_removeFolder(labelFolder));
unzip(zipName, labelFolder);
if isnan(report.RunSeconds)
	runText = sprintf('not run (%s)', report.RunResult);
else
	runText = sprintf('%s in %.0f s (%.1f min)', report.RunResult, report.RunSeconds, report.RunSeconds/60);
end
lines = {
	'Submission check (fcn_VDCore_checkProjectSubmission), written by the student''s own run'
	['Checked: ' char(datetime('now','Format','yyyy-MM-dd HH:mm:ss'))]
	['Run from the zip: ' runText]
	sprintf('Waits for a person: %s', fcn_INTERNAL_yesNo(~isempty(report.NeedsPerson)))
	};
lines = [lines; strcat({'  '}, report.NeedsPerson(:))];
lines{end+1} = sprintf('Problems found: %d', numel(report.Problems));
problemLines = strrep(report.Problems(:), newline, [newline '  ']);
lines = [lines; strcat({'  '}, problemLines)];
fid = fopen(fullfile(labelFolder, 'SUBMISSION_CHECK.txt'), 'w');
fprintf(fid, '%s\n', lines{:});
fclose(fid);
topItems = dir(labelFolder);
topItems = {topItems(~ismember({topItems.name}, {'.','..'})).name};
% Build the labelled zip under another name, then swap it in: if anything
% stops part way, the student's zip is left as it was
labelledZip = [tempname(checkRoot) '.zip'];
zip(labelledZip, topItems, labelFolder);
movefile(labelledZip, zipName, 'f');
end % Ends fcn_INTERNAL_labelZip

%% fcn_INTERNAL_yesNo
function textOut = fcn_INTERNAL_yesNo(flag)
if flag
	textOut = 'YES';
else
	textOut = 'no';
end
end % Ends fcn_INTERNAL_yesNo

%% fcn_INTERNAL_findOnComputer
% Where a file named in the code is on this computer: on the path, in the
% repo's Data folder, or anywhere under Assignments or StudentWork.
% Empty if not found.
function foundAt = fcn_INTERNAL_findOnComputer(name, repoRoot)
foundAt = which(name);
if ~isempty(foundAt) && isfile(foundAt)
	return
end
foundAt = '';
candidates = [dir(fullfile(repoRoot, 'Data', name)); ...
	dir(fullfile(repoRoot, 'Assignments', '**', name)); ...
	dir(fullfile(repoRoot, 'StudentWork', '**', name))];
candidates = candidates(~contains({candidates.folder}, 'zz_submissionCheck'));
if ~isempty(candidates)
	foundAt = fullfile(candidates(1).folder, candidates(1).name);
end
end % Ends fcn_INTERNAL_findOnComputer

%% fcn_INTERNAL_copyAdvice
% One plain step: copy file X from A to B
function advice = fcn_INTERNAL_copyAdvice(name, foundAt, originalFolder)
if isempty(originalFolder)
	destination = 'your project folder';
else
	destination = originalFolder;
end
if isempty(foundAt) || ~isfile(foundAt)
	advice = sprintf(['     FIX: find %s on your computer (it was not found here), copy it into\n       %s\n' ...
		'     and Submit again.'], name, destination);
else
	advice = sprintf('     FIX: copy the file\n       %s\n     into your project folder\n       %s\n     and Submit again.', foundAt, destination);
end
end % Ends fcn_INTERNAL_copyAdvice

%% fcn_INTERNAL_isOutsideFile
% True for a file your script needs that the instructor will not have:
% not in the zip, not MATLAB's own, not a course library (Utilities,
% Functions, Installer) and not a course file sitting directly in an
% assignment folder. A file in a SUBFOLDER of an assignment folder, in
% StudentWork, or outside this repo is your own work.
function isOutside = fcn_INTERNAL_isOutsideFile(fileName, checkFolder, repoRoot)
isOutside = false;
if startsWith(fileName, checkFolder) || startsWith(fileName, matlabroot)
	return
end
if ~startsWith(fileName, repoRoot)
	isOutside = true;
	return
end
relative = erase(fileName, [repoRoot filesep]);
parts = strsplit(relative, filesep);
if any(strcmp(parts{1}, {'Utilities','Functions','Installer'}))
	return
end
if strcmp(parts{1}, 'Assignments') && numel(parts) == 3
	return
end
if isscalar(parts)
	return
end
isOutside = true;
end % Ends fcn_INTERNAL_isOutsideFile

%% fcn_INTERNAL_removeFromPath
% Takes your own project folder (and its subfolders) off the path, so only
% the zip's copy can be found
function fcn_INTERNAL_removeFromPath(originalFolder)
if isempty(originalFolder) || ~isfolder(originalFolder)
	return
end
onPath = strsplit(path, pathsep);
toRemove = onPath(startsWith(onPath, originalFolder));
if ~isempty(toRemove)
	rmpath(toRemove{:});
end
end % Ends fcn_INTERNAL_removeFromPath

%% fcn_INTERNAL_restore
function fcn_INTERNAL_restore(oldPath, oldFolder)
path(oldPath);
cd(oldFolder);
end % Ends fcn_INTERNAL_restore

%% fcn_INTERNAL_orNone
function textOut = fcn_INTERNAL_orNone(fileName, checkFolder)
if isempty(fileName)
	textOut = '(not found)';
else
	textOut = erase(fileName, [checkFolder filesep]);
end
end % Ends fcn_INTERNAL_orNone

%% fcn_INTERNAL_removeFolder
function fcn_INTERNAL_removeFolder(folder)
if isfolder(folder)
	rmdir(folder, 's');
end
end % Ends fcn_INTERNAL_removeFolder
