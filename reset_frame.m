
function [out]=reset_frame(ref_f,cor_f,image_dir,stepsize)
ref_frame=sprintf('%06d',ref_f);
a11=['<Parameter name="reference_image" type="string" value="' image_dir 'img_' ref_frame '.png" />'];

cor_frame=sprintf('%06d',cor_f);
a13=['<Parameter name="' image_dir 'img_' cor_frame '.png" type="bool" value="true" />'];


a7=['<Parameter name="step_size" type="int" value="' num2str(stepsize) '" />'];



fid=fopen('input_matlab.txt','wt');
fold=fopen('input.txt','rt');
count=0;

while feof(fold)~=1
    count=count+1;
    aaaa=fgetl(fold);
    if count==7
        aa=a7;
    elseif count==11
        aa=a11;
    elseif count==13
        aa=a13;
    else
        aa=aaaa;
    end
    fprintf(fid,'%s\n',aa);
end
fclose(fid);
fclose(fold);
out=1;
end