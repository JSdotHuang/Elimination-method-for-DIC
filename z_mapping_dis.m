function [x_r_l,y_r_l] = z_mapping_dis(cor,p_sw,p_se,p_nw,i,x_r,y_r)
    %x_r:the known dis / old
%     cor=cor.';
x_r=x_r.';
y_r=y_r.';
    AB=p_se(1:2)-p_sw(1:2);
    AC=p_nw(1:2)-p_sw(1:2);
    
    AP=cor(:,i)-p_sw(1:2);

    dPAB_x=(AB.'*AP) / (norm(AB)^2) .*  (x_r(p_se(3),:)-x_r(p_sw(3),:));
    
    
    dPAB_y=(AB.'*AP) / (norm(AB)^2) .*  (y_r(p_se(3),:)-y_r(p_sw(3),:));
    

    dPAC_x=(AC.'*AP) / (norm(AC)^2) .*  (x_r(p_nw(3),:)-x_r(p_sw(3),:));
    x_r_l=x_r(p_sw(3),:)+dPAC_x+dPAB_x;
%     x_r_l=x_r(p_sw(3),:);
    
    dPAC_y=(AC.'*AP) / (norm(AC)^2) .*  (y_r(p_nw(3),:)-y_r(p_sw(3),:));
    y_r_l=y_r(p_sw(3),:)+dPAC_y+dPAB_y;
%     y_r_l=y_r(p_sw(3),:);
end

