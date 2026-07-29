clear
clc
%%
load Score_0back.mat
load Score_w.mat

averagedData = mean(reshape(Score_0back, 6, []));
s_0b = reshape(averagedData, 25, 1);
% no 7 10 21 23
% Define indices of elements to remove
indices_to_remove = [7, 10,21, 23];
% Remove elements at specified indices
s_0b(indices_to_remove) = [];
%%
averagedData = mean(reshape(Score_w, 6, [])); 
s_w= reshape(averagedData, 25, 1);
% no 7 21 23
% Define indices of elements to remove
% Remove elements at specified indices
s_w(indices_to_remove) = [];

%% get wei and jie map
b0_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_0b';   % con map
w_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_w';   % con map

s={'05','06','07','08','09','10','13','14','17','18','19','20','21','22','23','24','25','26','28','30','31'};
%s={'05','06','07','08','09','10',11,'13','14','15','17','18','19','20','21','22','23','24','25','26','27','28',29, '30','31'};
counter = 0;
all_0b = [];
all_w = [];
for subj= 1:numel(s)
    i = s(subj);
    dir1 = strcat(b0_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    all_0b = [all_0b;dir1];
    dir2 = strcat(w_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    all_w = [all_w;dir2];
end
%% mask 
mask = fmri_mask_image('J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\result_0b_jie_minus_w_jie\extract\sphere_8--8_38_48.nii');

% hippocanpus 
%% 
image_obj_all_0b = fmri_data(cellstr(all_0b)); 
image_obj_all_w = fmri_data(cellstr(all_w)); 

b0 = extract_roi_averages(image_obj_all_0b, mask);

b0_data = b0.dat;

w = extract_roi_averages(image_obj_all_w, mask);

w_data = w.dat;

brain = (1-b0_data)-(1-w_data); % jie - weijie 
%%
% load Score_0back.mat
% load Score_w.mat
% 
% dd = Score_0back - Score_w;
% 
% behavior = dd;

% load integration.mat
% averagedData = mean(reshape(integration, 6, []));
% integration = reshape(averagedData, 25, 1);
% 
% % Remove elements at specified indices
% integration(indices_to_remove) = [];
% z = integration;
%%
x = brain;
y = s_0b-s_w;
[h,p] = corr(x,y)

% h = figure ('Color', [1 1 1]);
% s1 = plot(x, y, 'ro');
% set(s1, 'MarkerSize', 8, 'LineWidth', 2);
% %%% regression line
% hold on
% l = lsline ;
% set(l,'LineWidth', 2)
% set(gca, 'FontSize', 20, 'YMinorTick','on','XMinorTick','on')
% h
