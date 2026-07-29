%%
clear
clc
subjects = {'sub-05';'sub-06';'sub-07';'sub-08';'sub-09';'sub-10';'sub-11';'sub-13';'sub-14';'sub-15';'sub-17';'sub-18';'sub-19';'sub-20';'sub-21';'sub-22';'sub-23';'sub-24';'sub-25';'sub-26';'sub-27';'sub-28';'sub-29';'sub-30';'sub-31'};
data_path='J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\pattern\wu';  
mask_fn = 'J:\Incubation\masks\grey_matter.nii'; 
out_path='J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_w';

load mask_w_B4B8.mat

counter  = 0;
for s = 1:length(subjects) 
    
    for r = 1:6
    sub = subjects{s};
  
    run = strcat('run-',num2str(r));
    output_path = fullfile(out_path,sub,run);
    sub_path = fullfile(data_path,sub,run);
    
     if ~exist(output_path)
        mkdir(output_path);
     end
    %% 
    
     counter = counter +1;
     if mask_w_B4B8(counter,:)==1
         
    data_q=fullfile(sub_path,'glm_qian_wei.nii');  % 0back qian   s
    ds_q=cosmo_fmri_dataset(data_q,'mask',mask_fn);
    data_h=fullfile(sub_path,'glm_hou_wei.nii');  %0back hou    
    ds_h=cosmo_fmri_dataset(data_h,'mask',mask_fn);
    %%
    all_ds=cosmo_stack({ds_q,ds_h});
    measure = @kernel_measure;
    voxel_count=100;
    
    trial = size(ds_h.samples,1);
    argus = struct();
    argus.trial_number = trial;
    
    nbrhood=cosmo_spherical_neighborhood(all_ds,'count',voxel_count);
    
    result = cosmo_searchlight(all_ds,nbrhood,measure,argus);
    cosmo_map2fmri(result, ...
        fullfile(output_path,'wei.nii'));
end
    end
end