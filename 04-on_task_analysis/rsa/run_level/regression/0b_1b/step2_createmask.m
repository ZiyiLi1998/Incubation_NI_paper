%-----------------------------------------------------------------------
clear; clc;
%%
b0_dir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_0b';   % con map
b1_dir = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\searchlight_1b';
 
out = 'J:\Incubation\LSS\rsa\psc_run_level_B15_vs_B48\regression\map\0b_1b';

s={'05','06','07','08','09','10','11','13','14','15','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31'};

mask = [];
for subj= 1:numel(s)
    
    
    for run = 1:6
        
    i = s(subj);
    
   
    dir1 = strcat(b0_dir,filesep,strcat('sub-',string(i)),filesep,strcat('run-',num2str(run)),filesep,'jie.nii');
    dir2 = strcat(b1_dir,filesep,strcat('sub-',string(i)),filesep,strcat('run-',num2str(run)),filesep,'jie.nii');
    
    if exist(dir1, 'file') && exist(dir2, 'file')
        
        mask = [mask;1];
   
    else
        mask = [mask;0];
    end
%-----------------------------------------------------------------------
 end
end
save mask.mat mask