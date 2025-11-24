
function [a]=connect_forward(regione,num_reap,load_01)
% change_ori(2);
% clear
% regione=1;
a=1;
addpath('D:\work\PROJECTS\SPECKLE_VIBRATION\FUNCTIONS_FOR_MATCHID\matlab\');
dname='D:\program\DICe\data\';
mat_name=['L_' num2str(regione) '_*.mat'];
if load_01==0
    makelast(dname,mat_name,regione);
end

% load(['Rt_' num2str(regione-1) '_final.mat'],'dis');
% 
% dis_c=dis;
files=dir([dname mat_name]);num_seg=length(files);
load([dname files(1).name]);

dis=zeros(4,num_frame); dis(3,1)=0;
[X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x,cor_y,X,Y,reference(ite),x_dis,y_dis,frame_sti,ind,ite,dis);
['succ, trial No. 0, seg num = 1, frame num=' num2str(sum(dis(3,:))) ', frame_sti=' num2str(sum(dis(3,:)))]




suc_seg=zeros(1,num_seg);suc_seg(1)=1;
mid_frame=ones(1,num_seg);
index_forward=1;tolee=0.1;
for il=1:num_seg
    load([dname 'L_' num2str(regione) '_' num2str(il) '.mat'],'ref_f');
    suc_ref(il)=ref_f;
end
% if load_01
% 
% eval(['load Rt_' num2str(regione) '_final.mat']);
% end
% for ikk=1:num_reap
%     if regione==5
%         range_x=[640,760];
%     end
%     % figure;plot(dis(1,:)); hold on; propertyeditor on;
%     dist_ref=zeros(1,num_frame);
%     for i=1000:num_frame
%         for ii=1:num_seg
%             if suc_seg(ii)==0 && dis(3,i)==1 && min(abs(i-index_forward))>0
%                 if abs(dis_c(1,i)-dis_c(1,suc_ref(ii)))<tolee && abs(i-ii)<2500
%                     dist_ref(i)=dist_ref(i)+1;
%                 end
%             end
%         end
%     end
%     [aa,bb]=sort(dist_ref,'ascend');
%     aa=flip(aa);bb=flip(bb);
%     % aa(1)
%     % bb(1)
%     if aa(1)==0
% 
%         dist_sort=ones(1,num_frame).*1000;
%         tolee=tolee+0.1;
%         for i=1000:num_frame
%             if dis(3,i)==1 && min(abs(i-index_forward))>0
%                 dist_sort(i)=abs(dis_c(1,i)-dis_c(1,suc_ref(1)));
%             end
%         end
%         [~,bb]=sort(dist_sort,'ascend');
%     end

%     index_forward(length(index_forward)+1)=bb(1);
%     count=0;
%     cor_frame=0;
%     for i=1:num_seg
%         if suc_seg(i)==0
%             count=count+1;
%             cor_frame(count)=suc_ref(i);
%         end
%     end
%     output_dir_cor='D:\work\Projects\SPECKLE_VIBRATION\DATA_FOR_MATLAB\COR_REF\';
%     mkdir(output_dir_cor);
%     [suc_frame,loc_suc,cor_01]=run_connect_cor_forward(image_dir,bb(1),output_dir_cor,cor_frame,range_x,range_y,regione,num_frame-sum(dis(3,:)));
%     if cor_01
%         aa=length(suc_frame);
% 
%         for i=1:length(suc_frame)
%             suc_seg(find(suc_ref==suc_frame(i)))=1;
%         end
%         for i=1:length(suc_frame)
%             il=find(suc_ref==suc_frame(i));
%             mid_frame(il)=bb(1);
%             % for kk=1:length(bb)
%             %     if dis(3,bb(kk))==1
%             %         mid_frame(il)=bb(kk);
%             %         break;
%             %     end
%             % end
% 
%             filesx=dir([output_dir_cor 'x_pic\img_*.csv']);
%             eval(['xx=load(''',output_dir_cor,'x_pic\' filesx(loc_suc(i)).name ' '');']);
%             cor_x=xx(:).';
%             filesy=dir([output_dir_cor 'y_pic\img_*.csv']);
%             eval(['yy=load(''',output_dir_cor,'y_pic\' filesy(loc_suc(i)).name ' '');']);
%             cor_y=yy(:).';
% 
%             filesu=dir([output_dir_cor 'u\img_*.csv']);
%             eval(['uu=load(''',output_dir_cor,'u\' filesu(loc_suc(i)).name ' '');']);
%             x_dis=uu(:).';
%             filesv=dir([output_dir_cor 'v\img_*.csv']);
%             eval(['vv=load(''',output_dir_cor,'v\' filesv(loc_suc(i)).name  ' '');']);
%             y_dis=vv(:).';
% 
%             [X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x,cor_y,X,Y,mid_frame(il),x_dis,y_dis,1,suc_frame(i),2,dis);
%             load([dname 'Rt_' num2str(regione) '_' num2str(find(suc_ref==suc_frame(i))) '.mat'],'ref_f','cor_x','cor_y','x_dis','y_dis','ind','frame_sti');
% 
%             if ind(1)>0
%                 aa=aa+length(ind);
%                 [X,Y,cor,count_fail,dis]=stitching_full(cor,cor_x,cor_y,X,Y,ref_f,x_dis,y_dis,frame_sti,ind,2,dis);
%                 for ir=1:length(ind)
%                     dis(4,ind(ir))=il;
%                 end
%             end
% 
% 
%             dis(4,suc_ref(il))=il;
%         end
% 
%     %  plot(dis(1,:)); hold on; propertyeditor on;xlim([1000,1500]);ylim([-1,1]);
%     % figure; plot(dis(1,:)); hold on; propertyeditor on;xlim([1000,1500]);ylim([-1,1]);
%         ['succ, trial No. ' num2str(ikk) ', seg num = ' num2str(length(suc_frame)) ', toal ' num2str(sum(suc_seg)) ' out of ' num2str(length(suc_seg)) ', frame num=' num2str(aa) ', frame_sti=' num2str(sum(dis(3,:)))]
% 
%     end
%    if sum(suc_seg)==length(suc_seg)
%        break;
%    end
%    if mod(ikk,50)==0
% 
%        eval(['save Rt_' num2str(regione) '_fina.mat']);
%    end
% end
% if load_01
%     eval(['save Rt_' num2str(regione) '_final.mat']);
% else
    eval(['save L_' num2str(regione) '_final.mat']);
% end
end

