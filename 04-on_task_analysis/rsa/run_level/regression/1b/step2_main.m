mydir = '../rsa/run_level/searchlight_1b';
image_names = filenames(fullfile(mydir, 'jie*nii'), 'absolute'); 
image_obj = fmri_data(image_names); 
%%
integration = importdata('FP_DMN.txt');
load mask.mat
indices = find(mask == 1);
integration = integration(indices);

%%
mask = '../masks/grey_matter.nii';    
maskdat = fmri_data(mask, 'noverbose');
%%
image_obj = apply_mask(image_obj, maskdat);
%%
image_obj.X = integration;
%%
out = regress(image_obj,'robust');

%t = select_one_image(t, 1);
% t.fullpath = fullfile(pwd, 'fdr05.nii');
% write(t,'overwrite')
%%
t = threshold(out.t, .05, 'fdr','k',3);
%t = threshold(out.t, .005, 'unc','k',10);
t = select_one_image(t, 1);
t.fullpath = fullfile(pwd, 'FPDM_fdrk3.nii');
write(t,'overwrite')

r = region(t);     
table(r);   

%Make a montage showing each significant region
%montage(r, 'colormap', 'regioncenters');

o2 = canlab_results_fmridisplay([], 'multirow', 1);
o2 = multi_threshold(t, o2, 'thresh', [.005 .01], 'sizethresh', [10 1], 'wh_montages', 1:2);
% o2 = title_montage(o2, 2, '1b FP-DMN integration predict 1b pattern similarity change p < .005 k 10 to p < .01 k 1');
% 
% 
%scn_export_papersetup(380);
%saveas(gcf, '1b.png');
