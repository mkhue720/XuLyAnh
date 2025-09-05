% clear all;
% cam = webcam;
% 
% I = snapshot(cam);
% 
% % Hiển thị ảnh
% subplot(2,2,1);
% imshow(I);
% title('Goc')
% 
% % loc tb
% k = ones(3,3) / 9;
% B = imfilter(I,k);
% subplot(2,2,2);
% imshow(B);
% title('Loc tb')
% 
% % loc tv
% 
% s = size(I);
% for i = 2:s(1) - 1
%     for j = 2:s(2) - 1
%         a = sort([I(i, j) I(i, j - 1) I(i, j + 1) I(i + 1, j) I(i - 1, j) I(i + 1, j + 1) I(i - 1, j - 1) I(i + 1, j - 1) I(i - 1, j + 1)]);
%         C(i, j) = uint8(a(5));
%     end
% end
% subplot(2,2,3);
% imshow(C);
% title('Loc tv')
% 
% % Xóa đối tượng camera
% clear cam;
% 