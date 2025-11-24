
function [dis_out,frame_sti,frame_lef,x_dis,y_dis,cor_x,cor_y,ind,cor_result]=check_DICe(dname,dis,err_tole,indexxx,ref_frame)
files=dir([dname,'*.mat']);
dis_out=dis;
num_frame=10000;
load([dname files(1).name]);
        num_sub=size(output,2);
% for i=1:length(files)
%     if indexxx==str2double(regexp(files(i).name,'\d*','match'))
%         load([dname files(1).name]);
%         num_sub=size(output,2);
%         break;
%     end
% end

cor_result=1;
count=0;
for i=1:length(files)
    load([dname files(i).name]);
    if num_sub==length(squeeze(output(1,:)))
        if (max(output(5,:))<err_tole) && (sum(output(5,:)<0)<1) && (min(output(5,:))>-2)
            count=count+1;
            cor_x(count,:)=output(1,:);
            cor_y(count,:)=output(2,:);
            x_dis(count,:)=output(3,:);
            y_dis(count,:)=output(4,:);
            err(count,:)=output(5,:);
            ind(count)=str2double(regexp(files(i).name,'\d*','match'));
        end
    end
end
num_f_p=count;
if num_f_p==0
    cor_result=0;
    x_dis=0;y_dis=0;cor_x=0;cor_y=0;ind=0;
end
count=0;
for i=1:num_f_p
    indexq=ind(i);

        
        for jj=1:length(err(i,:))
            if err(i,jj)==-1
                [~,index]=sort(((cor_x(i,:)-cor_x(i,jj)).^2+(cor_y(i,:)-cor_y(i,jj)).^2),'ascend');
                for kk=1:length(index)
                    if err(i,index(kk))>0
                        x_dis(i,jj)=x_dis(i,index(kk));
                        y_dis(i,jj)=y_dis(i,index(kk));
                    end
                end

            end
        end
        dis_out(1,indexq)=mean(x_dis(i,:));
        dis_out(2,indexq)=mean(y_dis(i,:));
        dis_out(3,indexq)=1;
        dis_out(5,indexq)=max(err(i,:));
        dis_out(6,indexq)=ref_frame;
        count=count+1;

    dis_out(4,indexq)=str2double(regexp(files(i).name,'\d*','match'));

end


% figure
% scatter(cor_x(1,:),cor_y(1,:));

frame_sti=sum(dis_out(3,1:num_frame))-sum(dis(3,1:num_frame));
frame_lef=num_frame-sum(dis_out(3,1:num_frame));

end







