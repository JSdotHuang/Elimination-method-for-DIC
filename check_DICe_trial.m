
function [pos_frame]=check_DICe_trial(dname,err_tole)
% aa=1
files=dir([dname,'*.mat']);
count=0;
% clear frame_sti frame_lef x_dis y_dis cor_x cor_y ind cor_result
for i=1:length(files)

    load([dname files(i).name])
    err=squeeze(output(5,:));
    if max(abs(err))<err_tole
        count=count+1;

        index=str2double(regexp(files(i).name,'\d*','match'));
       
        pos_frame(count)=index;
    end

end
if count==0
    pos_frame=0;
end
['possible frames' num2str(count)]

end






