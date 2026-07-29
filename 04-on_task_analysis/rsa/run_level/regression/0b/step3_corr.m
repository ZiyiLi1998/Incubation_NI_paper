
%%get 
clear
clc
%mask = fmri_mask_image( 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\regression\0b_1b\sphere_8-2_30_14.nii');
mask = fmri_mask_image( 'J:\Incubation\masks\Precuneus_L.nii');
mydir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_0b';
image_names = filenames(fullfile(mydir, 'jie*nii'), 'absolute'); % NA组con图  包括全部的例子     %剔除sub06  sub19
image_obj = fmri_data(image_names); 

data = extract_roi_averages(image_obj, mask);

brain=data.dat;

integration = importdata('FP_DMN.txt');
% no 7 23
load mask.mat
indices_of_ones = find(mask == 1);
integration = integration(indices_of_ones);
[h,p]=corr(brain,integration,'type','Spearman')
[h,p]=corr(brain,integration)