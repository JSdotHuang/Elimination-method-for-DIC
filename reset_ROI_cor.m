
function [out]=reset_ROI_cor(range)

% range=[1,2;1,200;1,2;1,2;];
a6=['        ' num2str(range(1,1)) ' ' num2str(range(1,2))];
a7=['        ' num2str(range(2,1)) ' ' num2str(range(2,2))];
a8=['        ' num2str(range(3,1)) ' ' num2str(range(3,2))];
a9=['        ' num2str(range(4,1)) ' ' num2str(range(4,2))];


fid=fopen('subset_defs1.txt','wt');
fold=fopen('ROI_ORIGIN.txt','rt');
count=0;

while feof(fold)~=1
    count=count+1;
    aaaa=fgetl(fold);
    if count==6
        aa=a6;
    elseif count==7
        aa=a7;
    elseif count==8
        aa=a8;
    elseif count==9
        aa=a9;
    else
        aa=aaaa;
    end
    fprintf(fid,'%s\n',aa);
end
fclose(fid);
fclose(fold);
out=1;
end