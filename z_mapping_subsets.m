function [cor_l_r]=z_mapping_subsets(cor_l,cor_lr,cor_lr_2)

cor_l_r=zeros(size(cor_l));
for i=1:length(cor_l)
    [~,p_sw,p_se,p_nw]=z_find_square(cor_lr.',cor_l.',i);
    cor_l_r(:,i)=(cor_l(1,i)-p_sw(1))/(p_se(1)-p_sw(1)).*(cor_lr_2(:,p_se(3))-cor_lr_2(:,p_sw(3)))+(cor_l(2,i)-p_sw(2))/(p_nw(2)-p_sw(2)).*(cor_lr_2(:,p_nw(3))-cor_lr_2(:,p_sw(3)));
    cor_l_r(:,i)=cor_l_r(:,i)+cor_lr_2(:,p_sw(3));
%     cor_l_r(:,i)=cor_ar(:,p_sw(3));
    
end

% if figu
% %     figure
% %     scatter(cor_r(1,:),cor_r(2,:),20,[0.8 0.3 0.3]); hold on;
% %     scatter(cor_l_r(1,:),cor_l_r(2,:),20,[0.3 0.3 0.3]); hold on;
% %     propertyeditor on;
% end

end