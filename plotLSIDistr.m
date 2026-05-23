function y=plotLSIDistr(LSI,title_,cmin,cmax)
% Sample data generation (Replace this with your actual data)
numPoints = size(LSI,1);
x = LSI(:,1); % Replace with your x-coordinates
y = LSI(:,2); % Replace with your y-coordinates
scalarValues = LSI(:,3); % Replace with your scalar values

% Define custom colormap
color_descriptions = {'Very Low', 'Low', 'Medium', 'High', 'Very High'};
colors = [
    0, 0.3, 0;       % Dark Green (Very Low)
    0.5, 1, 0.5;     % Light Green (Low)
    1, 1, 0;         % Yellow (Medium)
    1, 0.5, 0.5;     % Light Red (High)
    0.8, 0, 0        % Dark Red (Very High)
];

% Define color limits based on your scalar values
%cmin = min(scalarValues);
%cmax = max(scalarValues);

chunkSize = 100; % Number of points to plot in each iteration
numChunks = ceil(numPoints / chunkSize);

figure(); % Create a new figure
hold on;
customColormap = colormap(colors);

for i = 1:numChunks
    startIndex = (i - 1) * chunkSize + 1;
    endIndex = min(i * chunkSize, numPoints);
    
    % Extract chunk of data
    xChunk = x(startIndex:endIndex);
    yChunk = y(startIndex:endIndex);
    scalarValuesChunk = scalarValues(startIndex:endIndex);
    
    % Scatter plot for the chunk with specified colormap and marker sizes
    scatter(xChunk, yChunk, 10, scalarValuesChunk, 'filled');
    colormap(customColormap);
    clim([cmin, cmax]); % Set color axis limits
    
end

hold off

xlim([23.4,24.4])
ylim([35.15,35.75])

colorbar('Ticks', linspace(cmin, cmax, numel(color_descriptions)), ...
    'TickLabels', color_descriptions); % Display colorbar with custom tick labels
title(title_);
xlabel('X-axis');
ylabel('Y-axis');

% Set the aspect ratio
desired_aspect_ratio = [1.2386, 1, 1]; % [x_scale, y_scale, z_scale] for 3D plots (optional)
axis(gca, 'equal'); % Set equal aspect ratio
daspect(desired_aspect_ratio); % Set the desired aspect ratio

y=linspace(cmin, cmax, numel(color_descriptions));


end