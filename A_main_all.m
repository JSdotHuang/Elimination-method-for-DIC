%% start programe
for starter=1
    clear
    % add path for image
    image_dir='\';  
    % add path for DICe output   
    source_dir='\';
    % add path for data storage 
    mkdir('\');
    num_frame=length(dir([image_dir,'\img_*.png']));
    reference=1;
    dis=zeros(6,num_frame);X=0;Y=0;cor=0;
    dis(3,1)=1;
    dis(4,:)=1:num_frame;

end



% edit if multi region are analyzed separately
for region_num=1
    
    regione=region_num;
    % add original ROI
        range_x_0=[390,770];
        range_y=[90,450];
    

    start_ite=1;
    
    for ite=start_ite:10000
        
    % add path for intermidiate data storage 
        output_dir=['\' num2str(regione) '\' num2str(ite) '\'];  % data storage
        mkdir(output_dir);


        if ite>1
            [reference,dis]=find_ref_direct(dis,reference,ite,num_frame,regione);
        end
        
        ref_f=reference(ite);

        if ite>1
            range_x=[range_x_0(1)-20,range_x_0(2)+20];
        else
            range_x=range_x_0;
        end
        range=[range_x(1),range_y(1); range_x(2),range_y(1); range_x(2),range_y(2); range_x(1),range_y(2);];
        reset_ROI(range);

        [pos_frame]=run_DICe_trial(1,num_frame,image_dir,ref_f,output_dir,source_dir,dis);
        if pos_frame(1)>0

            [DICe_01,dis,frame_sti,frame_lef,x_dis,y_dis,cor_x,cor_y,ind,cor_result]=run_DICe(ite,1,image_dir,ref_f,output_dir,source_dir,dis,pos_frame);
            if ind(1)>0
                for iik=1:length(ind)
                    dis(3,ind(iik))=1;
                end
            end
        end
        ['frame_lef=' num2str(frame_lef) ', frame_sti=' num2str(frame_sti), ', pos_sti=' num2str(length(pos_frame))]

        
        if frame_lef<1
            break
        end
        

    end
end



