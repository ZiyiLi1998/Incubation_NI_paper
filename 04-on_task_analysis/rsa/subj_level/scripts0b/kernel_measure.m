function my_result = kernel_measure(ds,argus)
   
    my_result = struct();
    number = argus.trial_number;
    sample_qian = ds.samples(1:number,:);
    sample_hou = ds.samples(number+1:2*number,:);
    
     rall = 0;
     for x = 1:number
          r= corr(sample_qian(x,:)',sample_hou(x,:)');
          rall = rall+r;
     end
    
    my_result.samples = rall/number;
end