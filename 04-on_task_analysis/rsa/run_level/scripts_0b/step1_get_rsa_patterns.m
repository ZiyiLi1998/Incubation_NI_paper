clear;clc;
spm('Defaults','fMRI');
spm_jobman('initcfg');
S_dir = '../output_data_IU';  
data_name = dir([S_dir filesep 'sub*']);
data_out_dir = '../run_level/pattern/zero_back';
if ~exist(data_out_dir)
    mkdir(data_out_dir);
end
%% 0b b1b5

mask_0b_B1B5 = [];
for nsub = 1:size(data_name,1) 
    for run = 1:6
        
    stage_dir = [S_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*hou*B1*nii'));
    pattern5=filenames(fullfile(stage_dir,'*0b*hou*B5*nii'));
    pattern = [pattern1;pattern5];
    
    if all(strcmp(pattern, '??????????'))==0
        mask_0b_B1B5 = [mask_0b_B1B5;1];
        
        out_dir = [data_out_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
        
        if ~exist(out_dir)
            mkdir(out_dir);
        end
        
        matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
        matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_hou_jie.nii'];
        matlabbatch{1}.spm.util.cat.dtype = 4;
        matlabbatch{1}.spm.util.cat.RT = NaN;
        spm_jobman('run',matlabbatch);
        clear matlabbatch
    else
         mask_0b_B1B5 = [mask_0b_B1B5;0];
    end
    end
end

%  0b hou b4b8
mask_0b_B4B8 = [];
for nsub = 1:size(data_name,1) 
    for run = 1:6
        
    stage_dir = [S_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*hou*B4*nii'));
    pattern5=filenames(fullfile(stage_dir,'*0b*hou*B8*nii'));
    pattern = [pattern1;pattern5];
    
    if all(strcmp(pattern, '??????????'))==0
        mask_0b_B4B8 = [mask_0b_B4B8;1];
        
        out_dir = [data_out_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
        
        if ~exist(out_dir)
            mkdir(out_dir);
        end
        
        matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
        matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_hou_wei.nii'];
        matlabbatch{1}.spm.util.cat.dtype = 4;
        matlabbatch{1}.spm.util.cat.RT = NaN;
        spm_jobman('run',matlabbatch);
        clear matlabbatch
    else
         mask_0b_B4B8 = [mask_0b_B4B8;0];
    end
    end
end

%% qian b1b5
for nsub = 1:size(data_name,1) 
    for run = 1:6
        
    stage_dir = [S_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*qian*B1*nii'));
    pattern5=filenames(fullfile(stage_dir,'*0b*qian*B5*nii'));
    pattern = [pattern1;pattern5];
    
    if all(strcmp(pattern, '??????????'))==0
        
        
        out_dir = [data_out_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
        
        if ~exist(out_dir)
            mkdir(out_dir);
        end
        
        matlabbatch{1}.spm.util.cat.vols = cellstr(pattern);
        matlabbatch{1}.spm.util.cat.name = [out_dir filesep 'glm_qian_jie.nii'];
        matlabbatch{1}.spm.util.cat.dtype = 4;
        matlabbatch{1}.spm.util.cat.RT = NaN;
        spm_jobman('run',matlabbatch);
        clear matlabbatch
   
    end
    end
end

%%   qian b4b8
for nsub = 1:size(data_name,1) 
    for run = 1:6
        
    stage_dir = [S_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
    %%
    pattern1=filenames(fullfile(stage_dir,'*0b*qian*B4*nii'));
    pattern5=filenames(fullfile(stage_dir,'*0b*qian*B8*nii'));
    pattern = [pattern1;pattern5];
    
    if all(strcmp(pattern, '??????????'))==0
    
        out_dir = [data_out_dir filesep data_name(nsub).name filesep 'run-' num2str(run)];
        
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
    end
end





