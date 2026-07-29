clear;clc;
spm('Defaults','fMRI');
spm_jobman('initcfg');
S_dir = '../outputdata';  
data_name = dir([S_dir filesep 'sub*']);
data_out_dir = '../rsa/sub_level/pattern';

if ~exist(data_out_dir)
    mkdir(data_out_dir);
end


for nsub = 1:size(data_name,1)
    
    
    stage_dir = [S_dir filesep data_name(nsub).name];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*hou*B1*nii'));
    pattern5=filenames(fullfile(stage_dir,'*0b*hou*B5*nii'));
    
    pattern = [pattern1;pattern5];
    
    out_dir = [data_out_dir filesep data_name(nsub).name];
    
    if ~exist(out_dir)
        mkdir(out_dir);
    end
    
    matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
    matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_hou_jie.nii'];
    matlabbatch{1}.spm.util.cat.dtype = 4;
    matlabbatch{1}.spm.util.cat.RT = NaN;
    spm_jobman('run',matlabbatch);
    clear matlabbatch
    
end

% 
for nsub = 1:size(data_name,1)
    
    
    stage_dir = [S_dir filesep data_name(nsub).name];
    %%
   
    pattern2=filenames(fullfile(stage_dir,'*0b*hou*B4*nii'));
    pattern6=filenames(fullfile(stage_dir,'*0b*hou*B8*nii'));
    
    pattern = [pattern2;pattern6];
    
    out_dir = [data_out_dir filesep data_name(nsub).name];
    
    if ~exist(out_dir)
        mkdir(out_dir);
    end
    
    matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
    matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_hou_wei.nii'];
    matlabbatch{1}.spm.util.cat.dtype = 4;
    matlabbatch{1}.spm.util.cat.RT = NaN;
    spm_jobman('run',matlabbatch);
    clear matlabbatch
    
end

%% qian
for nsub = 1:size(data_name,1)
    
    stage_dir = [S_dir filesep data_name(nsub).name];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*qian*B1*nii'));
    
    pattern5=filenames(fullfile(stage_dir,'*0b*qian*B5*nii'));
   
    
    patternd = [pattern1;pattern5];
    
    out_dir = [data_out_dir filesep data_name(nsub).name];
    
    if ~exist(out_dir)
        mkdir(out_dir);
    end
    
    matlabbatch{1}.spm.util.cat.vols = cellstr(patternd);
    matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_qian_jie.nii'];
    matlabbatch{1}.spm.util.cat.dtype = 4;
    matlabbatch{1}.spm.util.cat.RT = NaN;
    spm_jobman('run',matlabbatch);
    clear matlabbatch
    
end

for nsub = 1:size(data_name,1)
    
    stage_dir = [S_dir filesep data_name(nsub).name];
    %%
  
    pattern2=filenames(fullfile(stage_dir,'*0b*qian*B4*nii'));
   
    pattern6=filenames(fullfile(stage_dir,'*0b*qian*B8*nii'));
    
    pattern = [pattern2;pattern6];
    
    out_dir = [data_out_dir filesep data_name(nsub).name];
    
    if ~exist(out_dir)
        mkdir(out_dir);
    end
    
    matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
    matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_qian_wei.nii'];
    matlabbatch{1}.spm.util.cat.dtype = 4;
    matlabbatch{1}.spm.util.cat.RT = NaN;
    spm_jobman('run',matlabbatch);
    clear matlabbatch
    
end




