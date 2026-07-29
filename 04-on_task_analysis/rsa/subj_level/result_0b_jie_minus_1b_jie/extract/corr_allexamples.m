clear
clc
%% mask 
mask = fmri_mask_image('J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\result_0b_jie_minus_1b_jie\extract\sphere_8-2_30_14.nii');% sphere_8-2_30_14
%mask = fmri_mask_image('J:\Incubation\masks\left_acc.nii');   % Right_Hippocampus_harvard_oxford
%%
load Score_0back.mat
load Score_1back.mat

averagedData = mean(reshape(Score_0back, 6, []));
s_0b = reshape(averagedData, 25, 1);
% no 7 23
% Define indices of elements to remove
indices_to_remove = [7, 21, 23];
% Remove elements at specified indices
s_0b(indices_to_remove) = [];
%%
averagedData = mean(reshape(Score_1back, 6, []));
s_1b = reshape(averagedData, 25, 1);
% no 7 21 23
% Define indices of elements to remove
indices_to_remove = [7, 21,23];
% Remove elements at specified indices
s_1b(indices_to_remove) = [];

%% get wei and jie map
b0_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_0b';   % con map
b1_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_1b';   % con map

s={'05','06','07','08','09','10','13','14','15','17','18','19','20','21','22','23','24','25','26','28','30','31'};
%s={'05','06','07','08','09','10','11','13','14','15','17','18','19','20','21','22','23','24','25','26','27','28','29', '30','31'};
counter = 0;
all_0b = [];
all_1b = [];
for subj= 1:numel(s)
    i = s(subj);
    dir1 = strcat(b0_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    all_0b = [all_0b;dir1];
    dir2 = strcat(b1_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    all_1b = [all_1b;dir2];
end


% hippocanpus 
%% 
image_obj_all_0b = fmri_data(cellstr(all_0b)); 
image_obj_all_1b = fmri_data(cellstr(all_1b)); 

b0 = extract_roi_averages(image_obj_all_0b, mask);

b0_data = b0.dat;

b1 = extract_roi_averages(image_obj_all_1b, mask);

b1_data = b1.dat;

brain = (1-b0_data)-(1-b1_data); % jie - weijie 
%%
% load Score_0back.mat
% load Score_w.mat
% 
% dd = Score_0back - Score_w;
% 
% behavior = dd;

load integration.mat
averagedData = mean(reshape(integration, 6, []));
integration = reshape(averagedData, 25, 1);
% no 7 23
% Define indices of elements to remove
indices_to_remove = [7, 21, 23];
% Remove elements at specified indices
integration(indices_to_remove) = [];
z = integration;
%%
x = brain;
y = s_0b-s_1b;

[h,p] = corr(x,y)
%[h,p] = corr(x,z)
%[r,p] = corr(x,y,'type','spearman')

