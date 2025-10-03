% Generate points for x between -2 and 1
x_coords = linspace(-2, 1, 5000);
% Create a vector of zeros to store the y-boundary points
y_coords = zeros(size(x_coords));

% Loops through each x-coordinate
for i = 1:length(x_coords)
    % Get the current x value
    current_x = x_coords(i);
    % Define the indicator function for this specific x
    indicator_fn = @(y) (fractal(current_x + 1i*y) < 100) * 2 - 1;
    
    % Check if the point on the real axis (y=0) is already outside the set.
    if indicator_fn(0) > 0 
        % If it is, the boundary height is 0. No need for bisection
        boundary_y = 0;
    else
        % Otherwise the point is inside, so we can use bisection to find the boundary between y=0 and y=2
        boundary_y = bisection(indicator_fn, 0, 2);
    end
    
    % Store the result in our y_coords vector.
    y_coords(i) = boundary_y;
end

% Plot the points to see the fractal boundary.
figure;
plot(x_coords, y_coords, '.');
title('Calculated Mandelbrot Set Boundary');
xlabel('Real Part (x)');
ylabel('Imaginary Part (y)');
grid on;


%Polynomial function fitting
%Adjusting values based on the plot
good_indices = (x_coords > -1.75) & (x_coords < 0.5);
% Create new variables for the cleaned data
x_data = x_coords(good_indices);
y_data = y_coords(good_indices);

% Fit a 15th-order polynomial to the cleaned data
order = 15;
p_coeffs = polyfit(x_data, y_data, order);

% Evaluate the polynomial at the x_data points
y_fit = polyval(p_coeffs, x_data);

% Plot the original data and the polynomial fit together
figure;
plot(x_data, y_data, 'bo', 'DisplayName', 'Boundary Data');
hold on; 
plot(x_data, y_fit, 'r-', 'LineWidth', 2, 'DisplayName', 'Polynomial Fit'); 
hold off;

title('Polynomial Fit of Mandelbrot Boundary');
xlabel('Real Part (x)');
ylabel('Imaginary Part (y)');
legend;
grid on;


% Get the start and end points from cleaned data range
s = min(x_data);
e = max(x_data);

% Use the poly_len function to find the length of the top half
top_half_length = poly_len(p_coeffs, s, e);
% The total length is twice the top half's length
total_length = 2 * top_half_length;

% Display the final result
fprintf('The final approximate length of the Mandelbrot boundary is: %.4f\n', total_length);
