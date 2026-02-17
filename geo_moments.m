function [M]=geo_moments(A)
%% This function Calculates the 8 Invariant Moments for the face image A
% the output of this function is a Vector M ; called the Feature vector
% the vector M is a column vector containing M1,M2,....M5

%% Calculate the required parameters
% define a co-ordinate system for image 
img = A;
[height, width] = size(A);
xgrid = repmat((-floor(height/2):1:ceil(height/2)-1)',1,width);
ygrid = repmat(-floor(width/2):1:ceil(width/2)-1,height,1);
[x_bar, y_bar] = centerOfMass(img,xgrid,ygrid);
% normalize coordinate system by subtracting mean
xnorm = x_bar - xgrid;
ynorm = y_bar - ygrid;

%% Calculate the central moments  
mu_11 = central_moments( img ,xnorm,ynorm,1,1);
mu_20 = central_moments( img ,xnorm,ynorm,2,0);
mu_02 = central_moments( img ,xnorm,ynorm,0,2);
mu_21 = central_moments( img ,xnorm,ynorm,2,1);
mu_12 = central_moments( img ,xnorm,ynorm,1,2);
mu_03 = central_moments( img ,xnorm,ynorm,0,3);
mu_30 = central_moments( img ,xnorm,ynorm,3,0);

% We computing the five geometric invariants using the central moments of
% order 3
M1   = mu_20 + mu_02;
M2   = (mu_20 - mu_02)^2 + 4*(mu_11)^2;
M3 = (mu_30 - 3*mu_12)^2 + (mu_03 - 3*mu_21)^2;
M4  = (mu_30 + mu_12)^2 + (mu_03 + mu_21)^2;
M5  = (mu_30 - 3*mu_12)*(mu_30 + mu_12)*((mu_30 + mu_12)^2 - 3*(mu_21 + mu_03)^2) + (3*mu_21 - mu_03)*(mu_21 + mu_03)*(3*(mu_30 + mu_12)^2 - (mu_03 + mu_21)^2);
M6   = (mu_20 - mu_02)*((mu_30 + mu_12)^2 - (mu_21 + mu_03)^2) + 4*mu_11*(mu_30 + mu_12)*(mu_21 + mu_03);
M7 = (3*mu_21 - mu_03)*(mu_30 + mu_12)*((mu_30 + mu_12)^2 - 3*(mu_21 + mu_03)^2) + (mu_30 - 3*mu_12)*(mu_21 + mu_03)*(3*(mu_30 + mu_12)^2 - (mu_03 + mu_21)^2);
M8 = mu_11*(mu_30 + mu_12)^2 - (mu_03 + mu_21)^2 - (mu_20 - mu_02)*(mu_30 + mu_12)*(mu_21 + mu_03);

M = [M1, M2, M3, M4, M5, M6, M7, M8];