%-----------------------------------------------------------------------
clear; clc;
%%
b0_dir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_0b';   % con map
b1_dir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_1b';
 
out = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\regression\map\0b_1b';

s={'05','06','07','08','09','10','11','13','14','15','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31'};

for subj= 1:numel(s)
    
    
    for run = 1:6
        
    spm_jobman('initcfg');
    spm('defaults', 'fMRI');
    
    i = s(subj);
    
    out_dir = strcat(out,filesep,strcat('sub-',string(i)),filesep,strcat('run-',num2str(run)));
    
   if ~exist(out_dir)
       mkdir(out_dir);
   end
    
   
    dir1 = strcat(b0_dir,filesep,strcat('sub-',string(i)),filesep,strcat('run-',num2str(run)),filesep,'jie.nii');
    dir2 = strcat(b1_dir,filesep,strcat('sub-',string(i)),filesep,strcat('run-',num2str(run)),filesep,'jie.nii');
    
    if exist(dir1, 'file') && exist(dir2, 'file')
        con=[dir1;dir2];
        matlabbatch{1}.spm.util.imcalc.input = cellstr(con);
    
    matlabbatch{1}.spm.util.imcalc.output = '0b-1b';
    
    matlabbatch{1}.spm.util.imcalc.outdir = cellstr(out_dir);
    matlabbatch{1}.spm.util.imcalc.expression = 'i1-i2';
    matlabbatch{1}.spm.util.imcalc.var = struct('name', {}, 'value', {});
    matlabbatch{1}.spm.util.imcalc.options.dmtx = 0;
    matlabbatch{1}.spm.util.imcalc.options.mask = 0;
    matlabbatch{1}.spm.util.imcalc.options.interp = 1;
    matlabbatch{1}.spm.util.imcalc.options.dtype = 4;
    spm_jobman('run', matlabbatch);
    clear matlabbatch;
        
        
        
        
        
    else
        continue;
    end
   
    
    
    end
    
end
%-----------------------------------------------------------------------


