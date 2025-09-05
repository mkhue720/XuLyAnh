clear all;
I=imread('.\1045-2.jpg');

% nhieu muoi tieu
% B = imnoise(A,'salt & pepper');
% subplot(3,2,1);
% imshow();
% mau sang xam
A=rgb2gray(I);

%tang do sang voi c = 5
c = 50;
s = size(I);

B = I + c;
%am ban
for i=1:s(1)
    for j = 1:s(2)
        D(i, j) = 255 - A(i,j);
    end
end
C = 255 - A;
subplot(2,2,1);
imshow(I);
title('Goc')
subplot(2,2,2);
imshow(A);
title('Xam')
subplot(2,2,3);
imshow(B);
title('Tang sang')
subplot(2,2,4);
imshow(C);
title('Am ban')