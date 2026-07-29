mydir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_0b';
image_names = filenames(fullfile(mydir, 'jie*nii'), 'absolute'); % NA组con图  包括全部的例子     %剔除sub06  sub19
image_obj = fmri_data(image_names); 
%%
integration = importdata('FP_DMN.txt');
% no 7 23
load mask.mat
indices_of_ones = find(mask == 1);

% 提取X中对应位置的数字
integration = integration(indices_of_ones);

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
t = threshold(out.t, .001, 'unc','k',20);
t = select_one_image(t, 1);
t.fullpath = fullfile(pwd, 'FP_DMN_p001_k20.nii');
write(t,'overwrite')


% o2 = montage(t, 'trans', 'full');
% o2 = title_montage(o2, 2, '0.005 unc');
% snapnow
r = region(t);     
table(r);   

save r_p001k20.mat r
save image_obj_p001k20.mat image_obj

%Make a montage showing each significant region
%montage(r, 'colormap', 'regioncenters');

