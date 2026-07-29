
counter=0;

for x=1:length(r)
    counter=counter+1;
    data(counter,:)=[x,r(1,counter).mm_center,r(1,counter).numVox,max(r(1,counter).val)];
end