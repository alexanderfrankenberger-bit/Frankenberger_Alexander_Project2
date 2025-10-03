function m = bisection(fn_f, s, e)

    % Set a tolerance for how accurate we need to be.
    tolerance = 1e-9;

    % Loop until the interval is smaller than our tolerance
    while (e - s) > tolerance
        % Calculate the midpoint of the current interval
        m = (s + e) / 2;

        % If the midpoint has the same sign as the start point it means the sign-change is in the upper half
        if sign(fn_f(m)) == sign(fn_f(s))
            s = m;
        else
            %Otherwise the sign-change is in the lower half
            e = m;
        end
    end

    % Once the interval is small enough, return the final midpoint, which is the boundary point of a fractal.
    m = (s + e) / 2;
end