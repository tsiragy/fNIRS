filename = uigetfile('*.mat');
output = importdata(filename);

name = erase(filename, ".mat");
tsv_name = append(name, "_events.tsv");
tsv_file = readtable(tsv_name, "FileType", "text", 'Delimiter','\t');

%% Read Data Columnwise into Table %% 

test = array2table(output.dc.dataTimeSeries);
source_labels = cell(1,length(output.dc.measurementList));
detector_labels = cell(1,length(output.dc.measurementList));
Hb_labels = cell(1,length(output.dc.measurementList));


for i = 1:length(output.dc.measurementList);
    source_labels{1,i} = output.dc.measurementList(1, i).sourceIndex;
    detector_labels{1,i} = output.dc.measurementList(1, i).detectorIndex;  
    Hb_labels{1,i} = output.dc.measurementList(1, i).dataTypeLabel;  
end 


labels = [source_labels; detector_labels];
labels = cell2mat(labels);


test.Properties.VariableNames = ["2-1 HbO","2-1 HbR","2-1 HbT","4-1 HbO","4-1 HbR","4-1 HbT", "1-1 HbO","1-1 HbR","1-1 HbT","4-2 HbO","4-2 HbR","4-2 HbT","6-2 HbO","6-2 HbR","6-2 HbT","3-2 HbO","3-2 HbR","3-2 HbT","2-3 HbO","2-3 HbR","2-3 HbT","4-3 HbO","4-3 HbR","4-3 HbT","7-3 HbO","7-3 HbR","7-3 HbT","5-3 HbO","5-3 HbR","5-3 HbT","4-4 HbO","4-4 HbR","4-4 HbT","6-4 HbO","6-4 HbR","6-4 HbT","7-4 HbO","7-4 HbR","7-4 HbT","8-4 HbO","8-4 HbR","8-4 HbT","10-5 HbO","10-5 HbR","10-5 HbT","12-5 HbO","12-5 HbR","12-5 HbT","9-5 HbO","9-5 HbR","9-5 HbT","12-6 HbO","12-6 HbR","12-6 HbT","14-6 HbO","14-6 HbR","14-6 HbT","11-6 HbO","11-6 HbR","11-6 HbT","10-7 HbO","10-7 HbR","10-7 HbT","12-7 HbO","12-7 HbR","12-7 HbT","15-7 HbO","15-7 HbR","15-7 HbT","13-7 HbO","13-7 HbR","13-7 HbT","12-8 HbO","12-8 HbR","12-8 HbT","14-8 HbO","14-8 HbR","14-8 HbT","15-8 HbO","15-8 HbR","15-8 HbT","16-8 HbO","16-8 HbR","16-8 HbT"];

test.("Time") = output.dc.time; %Add Time as a column at the end of the table

HbO = test(:,1:3:end);
HbR = test(:,2:3:end);
HbT = test(:,3:3:end);
% Convert the table to an array
dataArray_HbO = table2array(HbO(:,1:28));
dataArray_HbR = table2array(HbR(:,1:28));
dataArray_HbT = table2array(HbT(:,1:28));
time = table2array(test(:,end));

%% Split the table per hemisphere, based on the channels %% 
top_hemisphere = test(:,1:42); %all channels for the top hemisphere in Homer3 display 
bottom_hemisphere = test(:,43:end-1); %all channels for the bottom hemisphere in Homer3 display 

top_hemisphere = [top_hemisphere, test(:,end)];
bottom_hemisphere = [bottom_hemisphere, test(:,end)];



%% Create arrays for plotting %% 

HbO_top = table2array(HbO(:,1:14));
HbR_top = table2array(HbR(:,1:14));
HbT_top = table2array(HbT(:,1:14));


HbO_bot = table2array(HbO(:,15:end-1));
HbR_bot = table2array(HbR(:,15:end-1));
HbT_bot = table2array(HbT(:,15:end-1));




%% Create a new figure top hemisphere %%
% Define the updated labels for each subplot
HbO_top_labels = {'2-1 HbO', '4-1 HbO', '1-1 HbO', '4-2 HbO', '6-2 HbO', '3-2 HbO', '2-3 HbO', '4-3 HbO', '7-3 HbO', '5-3 HbO', '4-4 HbO', '6-4 HbO', '7-4 HbO', '8-4 HbO'};
HbR_top_labels = {'2-1 HbR', '4-1 HbR', '1-1 HbR', '4-2 HbR', '6-2 HbR', '3-2 HbR', '2-3 HbR', '4-3 HbR', '7-3 HbR', '5-3 HbR', '4-4 HbR', '6-4 HbR', '7-4 HbR', '8-4 HbR'};
HbT_top_labels = {'2-1 HbT', '4-1 HbT', '1-1 HbT', '4-2 HbT', '6-2 HbT', '3-2 HbT', '2-3 HbT', '4-3 HbT', '7-3 HbT', '5-3 HbT', '4-4 HbT', '6-4 HbT', '7-4 HbT', '8-4 HbT'};




events = table2array(tsv_file(:,1));

figure;

% Plot all columns on the same figure
subplot(3,1,1)
% Plot all columns on the same figure using the time variable as the x-axis
hold on;
for i = 1:size(HbO_top, 2)
    plot(time, HbO_top(:, i));
end
xline(events,'-')
hold off;
% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbO');
lgd = legend(HbO_top_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size


subplot(3,1,2)
hold on;
for i = 1:size(HbR_top, 2)
    plot(time, HbR_top(:, i));
end
xline(events,'-')
hold off;
% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbR');
lgd = legend(HbR_top_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size

subplot(3,1,3)
hold on;
for i = 1:size(HbT_top, 2)
    plot(time, HbT_top(:, i));
end
xline(events,'-')
hold off;

% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbT');
lgd = legend(HbT_top_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size

%Pause script to enlargen the figure
disp('Press a key !')  % Press a key here.You can see the message 'Paused: Press any key' in        % the lower left corner of MATLAB window.
pause;

% Automatically save the figure using the same base name
plot_name = append(name, "_Top_Hemisphere");
figure_filename = strcat(plot_name, '.png');  % Use the same name for the figure and add extension
saveas(gcf, figure_filename); % Save as PNG (or use exportgraphics for modern versions)



%% Create a new figure bottom hemisphere %%
% Define the labels for each subplot
HbO_bot_labels = {'10-5 HbO', '12-5 HbO', '9-5 HbO', '12-6 HbO', '14-6 HbO', '11-6 HbO', '10-7 HbO', '12-7 HbO', '15-7 HbO', '13-7 HbO', '12-8 HbO', '14-8 HbO', '15-8 HbO', '16-8 HbO'};
HbR_bot_labels = {'10-5 HbR', '12-5 HbR', '9-5 HbR', '12-6 HbR', '14-6 HbR', '11-6 HbR', '10-7 HbR', '12-7 HbR', '15-7 HbR', '13-7 HbR', '12-8 HbR', '14-8 HbR', '15-8 HbR', '16-8 HbR'};
HbT_bot_labels = {'10-5 HbT', '12-5 HbT', '9-5 HbT', '12-6 HbT', '14-6 HbT', '11-6 HbT', '10-7 HbT', '12-7 HbT', '15-7 HbT', '13-7 HbT', '12-8 HbT', '14-8 HbT', '15-8 HbT', '16-8 HbT'};

figure;

% Plot all columns on the same figure
subplot(3,1,1)
% Plot all columns on the same figure using the time variable as the x-axis
hold on;
for i = 1:size(HbO_bot, 2)
    plot(time, HbO_bot(:, i));
end
xline(events,'-')
hold off;
% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbO');
lgd = legend(HbO_bot_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size

subplot(3,1,2)
hold on;
for i = 1:size(HbR_bot, 2)
    plot(time, HbR_bot(:, i));
end
xline(events,'-')
hold off;
% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbR');
lgd = legend(HbR_bot_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size

subplot(3,1,3)
hold on;
for i = 1:size(HbT_bot, 2)
    plot(time, HbT_bot(:, i));
end
xline(events,'-')
hold off;

% Add labels and title
xlabel('Time');
ylabel('Values');
title('HbT');
lgd = legend(HbT_bot_labels, 'Location', 'eastoutside'); % Add the labels as a legend
set(lgd, 'FontSize', 8); % Reduce font size

% Pause the script to enlargen the figure
disp('Press a key !')  % Press a key here.You can see the message 'Paused: Press any key' in        % the lower left corner of MATLAB window.
pause;

% Automatically save the figure using the same base name
plot_name1 = append(name, "_Bottom_Hemisphere");
figure_filename1 = strcat(plot_name1, '.png');  % Use the same name for the figure and add extension
saveas(gcf, figure_filename1); % Save as PNG (or use exportgraphics for modern versions)


%% Write and Export the Data as CSV File %% 

savename = strcat(plot_name, '.csv');  % Append '.csv' extension, top hemisphere
writetable(top_hemisphere,savename) %export as csv file


savename1 = strcat(plot_name1, '.csv');  % Append '.csv' extension, bottom hemisphere
writetable(bottom_hemisphere,savename1) %export as csv file




%% Clear the workspace %% 
clear all
close all
clc


