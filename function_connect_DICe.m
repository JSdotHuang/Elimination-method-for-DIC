
function [lef]=function_connect_DICe(regione,loop_max,err,source_dir,min_f)

addpath('D:\work\PROJECTS\SPECKLE_VIBRATION\FUNCTIONS_FOR_MATCHID\matlab\');

mat_name=['L_' num2str(regione) '_*.mat'];
num_frame=10000;
dname='D:\program\DICe\data\';
files=dir([dname mat_name]);
mid_frame=ones(1,length(files));
trial_hist=zeros(length(files),num_frame);
% trial_hist(24,1)=7203;
load(['D:\program\DICe\L_' num2str(regione) '_final.mat']);
corl1=length(cor);
ind1=0;
num_seg=length(files);
if regione==1
    ccc=[70,76,87,89,90,91,95,96,98,99,100,101];
elseif regione==2
    ccc=[144,162,163,177,185,186,106,107,127,143];
elseif regione==3
    ccc=[24,41,59,65,95,96,106,108,116,117,124,125,126,127];
else

    ccc=[88,106,102,103,107,113,114,123,133,142,143,144,146,147,148,149];
end
for illl=1:length(files)
    load([dname 'L_' num2str(regione) '_' num2str(illl) '.mat'],'range_x','range_y','ind');
    range=[range_x(1),range_y(1); range_x(2),range_y(1); range_x(2),range_y(2); range_x(1),range_y(2);];
    reset_ROI(range);

    if suc_seg(illl)==0 && min(abs(illl-ccc))>0 && length(ind)>2

        load([dname 'L_' num2str(regione) '_' num2str(illl) '.mat'],'ref_f','cor_x','cor_y','x_dis','y_dis','ind','frame_sti');



        [ind1,x_dis1,y_dis1,cor_x1,cor_y1,loopp,trial_hist(illl,:)]=connect_key_DICe(dis,regione,source_dir,image_dir,ref_f,illl,ind,trial_hist(illl,:),err);
     
        if ind1~=0
          
            figure;
            plot(dis(1,:),'color',[0.3,0.3,0.3]);hold on;
            scatter(ind1,dis(1,ind1),'color',[0.3,0.3,0.3]);hold on;
            propertyeditor on;
            [X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x1,cor_y1,X,Y,ind1,x_dis1,y_dis1,1,ref_f,2,dis);

            suc_seg(illl)=1;mid_frame(illl)=ind1;

            figure;
            plot(dis(1,:),'color',[0.3,0.3,0.3]);hold on;
            scatter(ind1,dis(1,ind1),'color',[0.3,0.3,0.3]);hold on;
            propertyeditor on;

            figure;
            plot(dis(1,:),'color',[0.3,0.3,0.3]);hold on;
            scatter(ind1,dis(1,ind1),'color',[0.3,0.3,0.3]);hold on;
            propertyeditor on;
            if ind(1)>0
                [X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x,cor_y,X,Y,ref_f,x_dis,y_dis,frame_sti,ind,2,dis);
            end
            corl2=length(cor);
            plot(dis(1,:),'color',[0.7,0.3,0.3]);hold on;
            title(num2str(illl))
            propertyeditor on;
            ['SEG=' num2str(illl) ', count=' num2str(loopp) ', connected_seg=' num2str(sum(suc_seg)) ' out of ' num2str(length(files)-length(ccc)) ' ,frame_sti=' num2str(sum(dis(3,:))) ', sub lost=' num2str(corl1-corl2)]




        end
    end
    if ind1~=0
        eval(['save L_' num2str(regione) '_final.mat']);
        eval(['save D:\program\DICe\data_stiched\L_' num2str(regione) '_final' num2str(illl) '.mat']);
        break;
    end
    lef=num_frame-sum(dis(3,1:num_frame));

end
eval(['save L_' num2str(regione) '_final.mat']);

