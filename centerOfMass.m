function [x_bar, y_bar] = centerOfMass(img,xgrid,ygrid)

    eps = 10^(-6); % very small constant 
    x_bar = sum(sum((xgrid.*img)))/(sum(img(:))+eps);
    y_bar = sum(sum((ygrid.*img)))/(sum(img(:))+eps);

end