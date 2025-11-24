function [suc_frame,x_dis,y_dis,cor_x,cor_y,countt,trial_hist_n]=connect_key_DICe(dis_p,regione,source_dir,image_dir,index,il,ind,trial_hist,err)
% index=11474;
suc_frame=0;
if regione==1
    load(['LL_4_final.mat'],'dis','X','Y','cor');
    X=squeeze(X(:,1:10000));Y=squeeze(Y(:,1:10000));
elseif regione==2
    load(['LL_7_final.mat'],'dis','X','Y','cor');
    X=squeeze(X(:,1:10000));Y=squeeze(Y(:,1:10000));
elseif regione==3
    load(['LL_9_final.mat'],'dis','X','Y','cor');
    X=squeeze(X(:,1:10000));Y=squeeze(Y(:,1:10000));
else
    load(['LL_10_final.mat'],'dis','X','Y','cor');
    X=squeeze(X(:,1:10000));Y=squeeze(Y(:,1:10000));
end
out_dir='D:\program\DICe\results\cor_out\';
mkdir(out_dir);
        rmdir(out_dir,'s');
        mkdir(out_dir);
xx=mean(X(:,index));yy=mean(X(:,index));xxx=mean(X);yyy=mean(Y);
ref_seq=sqrt((xxx-xx).^2+(yyy-yy).^2);

[~,bb]=sort(ref_seq,'ascend');
countt=0;

for ikl=1:10000
    if dis_p(3,bb(ikl))==1 && min(abs(bb(ikl)-trial_hist))>0 && ((bb(ikl)-5000)*(index-5000))>0
        
        countt=countt+1;
        cor_frame=bb(ikl);
%         cor_frame=7203;
        out_name=bb(ikl);

        DICe_auto(image_dir,cor_frame,index,out_dir,out_name,source_dir,13);
        trial_hist(sum(trial_hist~=0)+1)=cor_frame;
        [~,~,~,x_dis,y_dis,cor_x,cor_y,ind1,~]=check_DICe(out_dir,dis,err,cor_frame,index);
        if ind1(1)==0
            suc_frame=0;x_dis=0;y_dis=0;cor_x=0;cor_y=0;
            if countt==20
                break;
            end
        else
            suc_frame=ind1;
            break;
        end
    end
end


rmdir(out_dir,'s');


if suc_frame==0
    ['seg=' num2str(il) ', error, frames_num=' num2str(length(ind))]
    x_dis=0;y_dis=0;cor_x=0;cor_y=0;
end





    trial_hist_n=trial_hist;


end