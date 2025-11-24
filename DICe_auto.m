
function [out]=DICe_auto(image_dir,ref_frame,cor_frame,output_dir,out_name,source_dir,stepsize)

%% set param

reset_frame(ref_frame,cor_frame,image_dir,stepsize);


%% run analysis
command = 'dice.exe -i input_matlab.txt -v -t';
[out_DICe,~] = system(command);

%% read result


[out]=read_DICe_single_frame(source_dir,output_dir,out_name,out_DICe);



% rmdir 'D:\program\DICe\results' s

% out=1;


end