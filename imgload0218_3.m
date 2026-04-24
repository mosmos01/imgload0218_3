A = imread("test.png");
[NY_img, NX_img, nch] = size(A);
NX=NX_img;
NY=round(NX*sqrt(2));

num_pages = ceil(NY_img / NY);  % 必要ページ数

for i = 0:(num_pages-1)
    start_row = i*NY + 1;
    end_row   = min((i+1)*NY, NY_img);

    % 切り出し
    A_cut = A(start_row:end_row, 1:NX, :);

    % 最後のページで余りが足りない場合は黒で埋める
    current_height = end_row - start_row + 1;
    if current_height < NY
        %blank = zeros(NY - current_height, NX, nch, 'uint8');  % 黒で埋める
        blank = 255*ones(NY - current_height, NX, nch, 'uint8');  % 白で埋める
        A_cut = [A_cut; blank];
    end

    % 保存
    imwrite(A_cut, sprintf("cut_top%02d.png", i+1));
end

