function [DICe_01,dis,frame_sti,frame_lef,x_dis,y_dis,cor_x,cor_y,ind,cor_result]=run_DICe(ite,cor_com,image_dir,ref_f,output_dir,source_dir,dis,pos_frame)
DICe_01=1;
% if ite>sweep_ite
%     tole=0;
% else
%     tole=0;
% end

stepsize=13;

for i=1:length(pos_frame)
        cor_frame=pos_frame(i);
        out_name=pos_frame(i);
        if cor_com
            DICe_auto(image_dir,ref_f,cor_frame,output_dir,out_name,source_dir,stepsize);
        end
end

       
[dis,frame_sti,frame_lef,x_dis,y_dis,cor_x,cor_y,ind,cor_result]=check_DICe(output_dir,dis,0.03,pos_frame(1),ref_f);




% count_error=0;
% while cor_result==0
%     count_error=count_error+1;
%     if count_error>tole
%         num_frame=sum(dis(3,:));
%         break;
%     end
%     if length(reference)<=ite
% 
%         [DIS,reference]=make_ref(reference,dis,ite);
%     end
% 
%     reference(ite:length(reference)-1)=reference(ite+1:length(reference));
%     reference=squeeze(reference(1:length(reference)-1));
%     ref_f=reference(ite);
% 
%     range_x=round(range_x+dis(1,ref_f));
%     range_y=round(range_y+dis(2,ref_f));
%     range=[range_x(1)-20,range_y(1)-20; range_x(2)+20,range_y(1)-20; range_x(2)+20,range_y(2)+20; range_x(1)-20,range_y(2)+20;];
%     reset_ROI(range);
% 
%     for i=2:num_frame
%         num=i;
%         if dis(3,num)==0
%             cor_frame=i;
%             out_name=i;
%             if cor_com
%                 DICe_auto(image_dir,ref_f,cor_frame,output_dir,out_name,source_dir);
%             end
%         end
%     end
% 
%     [dis,frame_sti,frame_lef,x_dis,y_dis,cor_x,cor_y,ind,cor_result]=check_DICe(output_dir,dis,num_frame);
% 
% end
% 
% if count_error>0
%     DICe_01=0;
% end

if cor_result==0
    DICe_01=0;
end


end
