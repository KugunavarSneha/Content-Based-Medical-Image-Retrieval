clc;    % Clear the command window.
workspace;  % Make sure the workspace panel is showing.

if ~exist('trainew.mat', 'file')
    efr = [];
    sfr = [];
    tfr = [];
    tot = [];
    iname = [];
    dbclass = [];
else
    load trainew.mat
end

% Ask user to confirm or change.
topLevelFolder = uigetdir();
if topLevelFolder == 0
    return;
end
% Get list of all subfolders.
allSubFolders = genpath(topLevelFolder);
% Parse into a cell array.
remain = allSubFolders;
listOfFolderNames = {};
while true
    [singleSubFolder, remain] = strtok(remain, ';');
    if isempty(singleSubFolder)
        break;
    end
    listOfFolderNames = [listOfFolderNames singleSubFolder];
end
numberOfFolders = length(listOfFolderNames);
%Process all image files in those folders.
for k = 1 : (numberOfFolders-1)
    % Get this folder and print it out.
    thisFolder = listOfFolderNames{k+1};
    fprintf('******Processing folder %s\n*****', thisFolder);
    filePattern = sprintf('%s/*.dcm', thisFolder);
    f=1;
    baseFileNames = dir(filePattern);
    numberOfImageFiles = length(baseFileNames);
    for f = 1 : numberOfImageFiles
        fullFileName = fullfile(thisFolder, baseFileNames(f).name);
        img = dicomread (fullFileName);
        im1= ((histeq(medfilt2(imadjust(img)))));
        [f4]=FDSROI(im2double(im1));
        Segout = ~f4;
        imroi = zeros (512);
        for i = 1:512
            for j = 1:512
                if (Segout(i,j) ==0)
                    imroi (i,j) =0;
                else
                    imroi (i,j) = im1(i,j);
                end
            end
        end
        EH = ehd(imroi, 0.1); % edge features
        GI = geo_moments(imroi); % shape features
        TX = texturefr(imroi); % texture features
        EGT = [EH, GI, TX];
        efr = [efr; EH];
        sfr = [sfr; GI];
        tfr = [tfr; TX];
        tot = [tot; EGT];
        iname =strvcat (iname, fullFileName);
        dbclass =[dbclass; k];
     end
 end
save trainew efr sfr tfr tot iname dbclass