function [output,p_ne,p_sw,p_se,p_nw]=z_find_square(cor_a,cor_l,i)
%cor_l: original cor middile point
%  cor_a is zround cor_l
% 前面那个围着后面那个
% cor_a=cor_a.';
% cor_l=cor_l.';
count=0;
% int=(cor_a(1,:)>cor_l(1,i)).*(cor_a(1,:)-cor_l(1,i)).*(cor_a(2,:)>cor_l(2,i)).*(cor_a(2,:)-cor_l(2,i));
% [int_1,int_2]=sort(int);
% int_3=int_2(find(int_1,1,'first'));
% if max(int)==min(int)
%     count=count+1;
% else
% p_ne=cor_a(:,int_3);p_ne(3)=int_3;
% end
p_ne=0;

int=(cor_a(1,:)<cor_l(1,i)).*(cor_l(1,i)-cor_a(1,:)).*(cor_a(2,:)<cor_l(2,i)).*(cor_l(2,i)-cor_a(2,:));
[int_1,int_2]=sort(int);
int_3=int_2(find(int_1,1,'first'));
if max(int)==min(int)
    count=count+1;
else
    p_sw=cor_a(:,int_3);p_sw(3)=int_3;
end

int=(cor_a(1,:)>cor_l(1,i)).*(cor_a(1,:)-cor_l(1,i)).*(cor_a(2,:)<cor_l(2,i)).*(cor_l(2,i)-cor_a(2,:));
[int_1,int_2]=sort(int);
int_3=int_2(find(int_1,1,'first'));
if max(int)==min(int)
    count=count+1;
else
    p_se=cor_a(:,int_3);p_se(3)=int_3;
end

int=(cor_a(1,:)<cor_l(1,i)).*(cor_l(1,i)-cor_a(1,:)).*(cor_a(2,:)>cor_l(2,i)).*(cor_a(2,:)-cor_l(2,i));
[int_1,int_2]=sort(int);
int_3=int_2(find(int_1,1,'first'));
if max(int)==min(int)
    count=count+1;
else
    p_nw=cor_a(:,int_3);p_nw(3)=int_3;
end
if count>0
    output=0;
    p_ne=0;p_sw=0;p_se=0;p_nw=0;
else
    output=1;
end

% figure
% scatter(p_ne(1),p_ne(2),200,[0.8 0.3 0.3],'filled'); hold on;
% scatter(p_nw(1),p_nw(2),200,[0.3 0.5 0.3],'filled'); hold on;
% scatter(p_sw(1),p_sw(2),200,[0.3 0.3 0.5],'filled'); hold on;
% scatter(p_se(1),p_se(2),200,[0.3 0.3 0.3],'filled'); hold on;
% scatter(cort(1,i),cort(2,i),400,[0.8 0.8 0.8],'filled'); hold on;
% propertyeditor on;

end