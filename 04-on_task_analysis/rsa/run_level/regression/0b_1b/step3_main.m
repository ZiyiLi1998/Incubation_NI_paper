mydir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\regression\map\0b_1b';
image_names = filenames(fullfile(mydir, '0b-1b*nii'), 'absolute'); % NA组con图  包括全部的例子     %剔除sub06  sub19
image_obj = fmri_data(image_names); 
%%
integration = importdata('FP_DMN_dif.txt');
load mask.mat
indices_of_ones = find(mask == 1);

% 提取X中对应位置的数字
integration = integration(indices_of_ones);
% no 7 23
% Define indices of elements to remove
%%
mask = 'J:\Incubation\masks\grey_matter.nii';    
maskdat = fmri_data(mask, 'noverbose');
%%
image_obj = apply_mask(image_obj, maskdat);
%%
image_obj.X = integration;
%%
out = regress(image_obj,'robust');
%t = threshold(out.t, .05, 'fdr');
% t = select_one_image(t, 1);
% t.fullpath = fullfile(pwd, 'fdr05.nii');
% write(t,'overwrite')
%%
t = threshold(out.t, .001, 'unc','k',3);
t = select_one_image(t, 1);
t.fullpath = fullfile(pwd, '001k3.nii');
write(t,'overwrite')


% snapnow
r = region(t);     
table(r);
