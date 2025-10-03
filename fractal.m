function it = fractal(c)
    % Initialize z to 0.
    z = 0;

    % Set the maximum number of iterations.
    max_iter = 100;

    % Loop from 1 up to the maximum number of iterations.
    for it = 1:max_iter
        % Applys the Mandelbrot equation 5.1: z = z^2 + c.
        z = z^2 + c;

        % Check for the divergence condition |z| > 2.0.
        if abs(z) > 2.0
            % If the sequence diverges, the script stops and returns the
            % current iteration count.
            return;
        end
    end

    % If the loop completes without diverging, the point should
    % be in the set, then we return the maximum iteration count.
    it = max_iter;
end