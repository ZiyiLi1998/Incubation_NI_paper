mydir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_0b';
image_names = filenames(fullfile(mydir, 'jie*nii'), 'absolute'); % NA组con图  包括全部的例子     %剔除sub06  sub19
image_obj = fmri_data(image_names); 
%%
integration = importdata('FP_DMN.txt');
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
t.fullpath = fullfile(pwd, 'FPDMNp005k10.nii');
write(t,'overwrite')


% o2 = montage(t, 'trans', 'full');
% o2 = title_montage(o2, 2, '0.005 unc');
% snapnow
r = region(t);     
table(r);   

% save r.mat r
% save image_obj.mat image_obj
%Make a montage showing each significant region
%montage(r, 'colormap', 'regioncenters');


o2 = canlab_results_fmridisplay([],'multirow',1);
o2 = multi_threshold(t, o2, 'thresh', [.005 .05], 'sizethresh', [10 1], 'wh_montages', 1:2);
%o2 = title_montage(o2, 2, '1b FP-DMN integration predict 1b pattern similarity change p < .005 k 10 to p < .01 k 1');

scn_export_papersetup(380);
saveas(gcf, '0b.png');


