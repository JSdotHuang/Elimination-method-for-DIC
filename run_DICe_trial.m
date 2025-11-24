function [pos_frame]=run_DICe_trial(cor_com,num_frame,image_dir,ref_f,output_dir,source_dir,dis)
% num_frame=10000;
mkdir(output_dir);
rmdir(output_dir,'s');
mkdir(output_dir);
for i=1:num_frame
    num=i;
    
    if dis(3,num)==0
        
        cor_frame=i;
        
        out_name=i;
        if cor_com
            DICe_auto_trial(image_dir,ref_f,cor_frame,output_dir,out_name,source_dir);
        end
    end
end
[pos_frame]=check_DICe_trial(output_dir,0.03);

files_vic=dir(output_dir);
for i=1:length(files_vic)
    delete([output_dir files_vic(i).name]);
end

end
