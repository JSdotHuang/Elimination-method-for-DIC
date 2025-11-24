
function [output]=read_DICe_single_frame(dname,output_dir,num,out_DICe)
% dname='D:\program\DICe\results\';% 输入1（文件位置）
files=dir([dname,'DICe_solution_*']);
mats_l={};
for n=1:length(files)
    fp=fopen([dname,files(n).name],'r');
    ch=fread(fp,1);
    cnt=0;
    while ch~=10
        
        if(ch==44)
            cnt=cnt+1;
        end
        ch=fread(fp,1);
    end 
    fmt=[repmat('%f,',[1,cnt]),'%f'];
    C=textscan(fp,fmt);
    mats_l{n}=cell2mat(C);
    fclose(fp);
end

L=zeros(size(mats_l{1,1},1),10,size(mats_l,2));
 for i=1:size(mats_l,2)
    for j=1:size(mats_l{1,1},1)
       L(j,:,i)=mats_l{1,i}(j,:);
    end
 end
output=squeeze(L(:,2:6)).';
out=1;
if out_DICe==1
    output(5,1)=-100;
end
save([output_dir sprintf('%06d',num) '.mat'],'output');