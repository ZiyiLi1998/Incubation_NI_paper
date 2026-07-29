clear; clc;
spm_jobman('initcfg');
spm('defaults', 'fMRI');
matlabbatch{1}.spm.stats.factorial_design.dir = {'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\result_0b_jie_minus_1b_jie'};  %%  output path
%%
back0_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_0b';   % con map
back1_dir = 'J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\searchlight_1b';

s={'05','06','07','08','09','10','13','14','15','17','18','19','20','21','22','23','24','25','26','28','30','31'};

n=1;

for subj= 1:numel(s)
    i = s(subj);
    
    dir1 = strcat(back0_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    dir2 = strcat(back1_dir,filesep,strcat('sub-',string(i)),filesep,'jie.nii');
    con=[dir1;dir2];
    
    matlabbatch{1}.spm.stats.factorial_design.des.pt.pair(n).scans = cellstr(con);
        
    n=n+1;
end

matlabbatch{1}.spm.stats.factorial_design.des.pt.gmsca = 0;
matlabbatch{1}.spm.stats.factorial_design.des.pt.ancova = 0;
matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.em = {'J:\Incubation\masks\grey_matter.nii'};
matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
matlabbatch{2}.spm.stats.fmri_est.spmmat(1) = cfg_dep('Factorial design specification: SPM.mat File', substruct('.','val', '{}',{1}, '.','val', '{}',{1}, '.','val', '{}',{1}), substruct('.','spmmat'));
matlabbatch{2}.spm.stats.fmri_est.write_residuals = 0;
matlabbatch{2}.spm.stats.fmri_est.method.Classical = 1;
matlabbatch{3}.spm.stats.con.spmmat(1) = cfg_dep('Model estimation: SPM.mat File', substruct('.','val', '{}',{2}, '.','val', '{}',{1}, '.','val', '{}',{1}), substruct('.','spmmat'));
matlabbatch{3}.spm.stats.con.consess{1}.tcon.name = '0-1';
matlabbatch{3}.spm.stats.con.consess{1}.tcon.weights = [1 -1];
matlabbatch{3}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
matlabbatch{3}.spm.stats.con.consess{2}.tcon.name = '1-0';
matlabbatch{3}.spm.stats.con.consess{2}.tcon.weights = [-1 1];
matlabbatch{3}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
matlabbatch{3}.spm.stats.con.delete = 0;
spm_jobman('run', matlabbatch);
