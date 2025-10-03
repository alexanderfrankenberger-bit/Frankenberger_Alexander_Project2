function l = poly_len(p, s, e)

    % Find the coefficients of the derivative of the polynomial.
    p_deriv = polyder(p);

    % Define the integrand for the arc length formula as an anonymous function.
    integrand = @(x) sqrt(1 + polyval(p_deriv, x).^2);

    % Use MATLAB's built-in numerical integrator to calculate the length.
    l = integral(integrand, s, e);
end