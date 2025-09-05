I=imread('.\1045-2.jpg');
Isp = imnoise(I,'salt & pepper');
Ig = imnoise(I,'gaussian',0.02);
k = ones(3,3) / 9
A = imfilter(I,k);
B = imfilter(Isp,k);
C = imfilter(Ig,k);
subplot(3,2,1);
imshow(I);
subplot(3,2,2);
imshow(A);
subplot(3,2,3);
imshow(Isp);
subplot(3,2,4);
imshow(B);
subplot(3,2,5);
imshow(Ig);
subplot(3,2,6);
imshow(C);