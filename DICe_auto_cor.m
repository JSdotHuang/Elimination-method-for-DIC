
function [out]=DICe_auto_cor(image_dir,ref_frame,cor_frame,output_dir,out_name,source_dir)

%% set param

reset_frame_cor(ref_frame,cor_frame,image_dir);


%% run analysis
command = 'dice.exe -i input_matlab.txt -v -t';
[out_DICe,~] = system(command);

%% read result


[out]=read_DICe_single_frame(source_dir,output_dir,out_name,out_DICe);



% rmdir 'D:\program\DICe\results' s

% out=1;


end