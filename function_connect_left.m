
function [lef]=function_connect_left(regione,loop_max,err,source_dir,min_f)

addpath('D:\work\PROJECTS\SPECKLE_VIBRATION\FUNCTIONS_FOR_MATCHID\matlab\');

mat_name=['L_' num2str(regione) '_*.mat'];
num_frame=10000;
dname='D:\program\DICe\data\';
files=dir([dname mat_name]);
mid_frame=ones(1,length(files));

load(['D:\program\DICe\L_' num2str(regione) '_final.mat']);



corl1=length(cor);
ind1=0;
num_seg=length(files);

load([dname 'L_' num2str(regione) '_2.mat'],'range_x','range_y');
range=[range_x(1),range_y(1); range_x(2),range_y(1); range_x(2),range_y(2); range_x(1),range_y(2);];
reset_ROI(range);
for illl=6522:10000

    ind1=0;
    if dis(3,illl)==0
        [~,num_ss]=max(index_left==illl);
        [ind1,x_dis1,y_dis1,cor_x1,cor_y1,loopp,left_hist(num_ss,:)]=connect_key_DICe(dis,regione,source_dir,image_dir,illl,illl,1,left_hist(num_ss,:),err);

        if ind1~=0
            figure;
            plot(dis(1,:),'color',[0.3,0.3,0.3]);hold on;
            scatter(ind1,dis(1,ind1),'color',[0.3,0.3,0.3]);hold on;
            propertyeditor on;
            [X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x1,cor_y1,X,Y,ind1,x_dis1,y_dis1,1,illl,2,dis);



            corl2=length(cor);
            plot(dis(1,:),'color',[0.7,0.3,0.3]);hold on;
            title(num2str(illl))
            propertyeditor on;
            ['SEG=' num2str(illl) ', count=' num2str(loopp) ', connected_seg=' num2str(sum(dis(3,:))) ' out of ' num2str(10000) ' ,frame_sti=' num2str(sum(dis(3,:))) ', sub lost=' num2str(corl1-corl2)]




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

