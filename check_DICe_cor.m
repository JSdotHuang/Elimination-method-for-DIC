
function [amp,eee]=check_DICe_cor(dname,count)
% aa=1
files=dir([dname,'*.mat']);



        load([dname files(count).name])
        eee=mean(abs(output(5,:)));
amp=1;

%     [rank_amp,rank_e]=sort(eee,'ascend');
% 
% eee=rank_e(1);
% amp=rank_amp(1);

% files_vic=dir(dname);
% for i=1:length(files_vic)
%     delete([dname files_vic(i).name]);
% end
