data = readtable('J:\Incubation\LSS\rsa\psc_sub_level_B15_vs_B48\glm_results_0b_1b.csv');
%%
Score_0b = load('Score_0back.mat');
s_0b = Score_0b.Score_0back;
averagedData = mean(reshape(s_0b, 6, []));
s_0b = reshape(averagedData, 25, 1);
Score_1b = load('Score_1back.mat');
s_1b = Score_1b.Score_1back;
averagedData = mean(reshape(s_1b, 6, []));
s_1b = reshape(averagedData, 25, 1);
%%
indices_to_remove = [7, 21, 23];
s_0b(indices_to_remove) = [];
s_1b(indices_to_remove) = [];
%%

aregions = {'AU','CER','CO','DA','DM','FP','MEM','SAL','SOM','SUB','UNC','VA','VIS'};
matrix_P = [];
matrix_r= [];
for i = 1:length(aregions)
    %row = aregions(i);
   
    %    col = aregions(j);
        %%
        b0 = data(data.Network == string(aregions(i)),:);
        b0_dat = b0(strcmp(b0.Network,string(aregions(i))),3);
        x = table2array(b0_dat);
        %%
        %[r,p]=corr(table2array(b0_dat),s_0b,'Type','Spearman');
        [r,p]=corr(x,s_0b-s_1b);
        %[h,p,ci,stats] = ttest(table2array(b0_dat),table2array(b1_dat));
        matrix_P(i) = p;
        matrix_r(i) = r;
        %%
%         if i == 6   
%            if j ==5
%             save_dat = [x-b1_d,s_0b-s_1b];
%             csvwrite('data_corrsub.csv',save_dat);
%            end
%         end
  
end
