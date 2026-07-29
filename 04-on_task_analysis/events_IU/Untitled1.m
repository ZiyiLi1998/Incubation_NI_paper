%% run1
clear;clc
event_data_path='J:\Incubation\First_level\Pre_proc_data';%数据路径,存放每个被试的文件夹
mod_data_path='J:\Incubation\LSS\LSS_events';
subjects_ids={'sub05','sub06','sub07','sub08','sub09','sub10','sub11','sub13','sub14','sub15','sub17','sub18','sub19','sub20','sub21','sub22','sub23','sub24','sub25','sub26','sub27','sub28','sub29','sub30','sub31'};% 被试编号
% 被试编号
nsubjects=numel(subjects_ids);% 被试个数

output_path ='J:\Incubation\LSS\LSS_events_B';

for i_subj=1:nsubjects
    subjects_id=subjects_ids{i_subj};
    output = fullfile(output_path,subjects_id);
    %%
    event_sub_path=fullfile(event_data_path,subjects_id,'condition');
    event_sub_fn=dir([event_sub_path,'/*.txt']);
    %% 
    mod_sub_path=fullfile(mod_data_path,subjects_id);
    mod_sub_fn=dir([mod_sub_path,'/*.csv']);
    
    %%

if ~exist(output)
    mkdir(output);
end

    for k = 1:6

        ev_runfile=event_sub_fn(k).name;
        ev_runfilename=[event_sub_path,filesep,ev_runfile];
        ev=readtable(ev_runfilename, 'FileType', 'text');
        %% 
        mod_runfile=mod_sub_fn(k).name;
        mod_runfilename=[mod_sub_path,filesep,mod_runfile];
        mod=readtable(mod_runfilename);
        %%
        
        % 创建一个新的 mod 表，将 ev 表中匹配的 pic_num 值添加到 mod 表中
mod_with_B = mod;
nrow = size(mod_with_B,1);
mod_with_B.newV = repmat({''}, nrow, 1);
% 遍历 mod 表的每一行
for i = 1:height(mod)
    % 获取 mod 表当前行的 onset 值
    current_onset = mod.onset(i);
    
    % 在 ev 表中查找匹配的 onset 值
    matching_row_index = find(ev.onset == current_onset, 1);
    
    % 如果找到匹配项，则将相应的 pic_num 值添加到 mod_with_pic_num 表中
    if ~isempty(matching_row_index)
        mod_with_B.newV(i) = ev.RAT(matching_row_index);
    else
        % 如果找不到匹配项，则将 pic_num 设置为 9999
        mod_with_B.pic_num(i) = 9999;
    end
end
        
        %%
        %T = table(onset,duration,trial_type,pic_num,run,subject);
        
        run_number=num2str(k);

        T_name=strcat(subjects_id,'_run-',run_number,'_events.csv'); 
        
        save_fn=[output,filesep,T_name];
        
        writetable(mod_with_B,save_fn,'FileType','text','Delimiter','\t');
    end
end

