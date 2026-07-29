mydir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_0b';
image_names = filenames(fullfile(mydir, 'jie*nii'), 'absolute'); % NA组con图  包括全部的例子     %剔除sub06  sub19
image_obj = fmri_data(image_names); 
%%
integration = importdata('FP_MEM.txt');
% no 7 23
% Define indices of elements to remove
indices_to_remove = [7, 23];
% Remove elements at specified indices
integration(indices_to_remove) = [];

%%
mask = 'J:\Incubation\masks\grey_matter.nii';    %制
maskdat = fmri_data(mask, 'noverbose');
%%
image_obj = apply_mask(image_obj, maskdat);
%%
image_obj.X = integration;
%%
out = regress(image_obj,'robust');
%t = threshold(out.t, .05, 'fdr','k',3);
% t = select_one_image(t, 1);
% t.fullpath = fullfile(pwd, 'fdr05.nii');
% write(t,'overwrite')
%%
t = threshold(out.t, .005, 'unc','k',10);
t = select_one_image(t, 1);
t.fullpath = fullfile(pwd, 'p005k10.nii');
write(t,'overwrite')


% o2 = montage(t, 'trans', 'full');
% o2 = title_montage(o2, 2, '0.005 unc');
% snapnow
r = region(t);     
table(r);   

%Make a montage showing each significant region
%montage(r, 'colormap', 'regioncenters');

% o2 = canlab_results_fmridisplay([], 'multirow', 2);
% o2 = multi_threshold(t, o2, 'thresh', [.01 .05], 'sizethresh', [10 10], 'wh_montages', 1:2);
% o2 = title_montage(o2, 2, 'Behavioral predictor: Reappraisal success (p < .001 one-tailed and showing extent');
% 
% metaimg = 'J:\Incubation\masks\Precuneus_LR.nii';
% 
% r = region(metaimg);
% 
% % Add these to the bottom montages
% o2 = addblobs(o2, r, 'maxcolor', [1 0 0], 'mincolor', [.7 .2 .5], 'wh_montages', 3:4);
% 
% o2 = title_montage(o2, 4, 'Neurosynth mask: Emotion regulation');

