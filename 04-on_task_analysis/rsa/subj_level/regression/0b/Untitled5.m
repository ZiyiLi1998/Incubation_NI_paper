% Select the Neurosynth meta-analysis map
metaimg = 'J:\Incubation\masks\Precuneus_R.nii';
r = region(metaimg);

% Extract data from all regions
r = extract_data(r, image_obj);

r = table(r);

% Make a montage showing each significant region
montage(r, 'colormap', 'regioncenters');

% Set up the scatterplots
nrows = floor(sqrt(length(r)));
ncols = ceil(length(r) ./ nrows);
create_figure('scatterplot_region', nrows, ncols);

% Make a loop and plot each region
for i = 1:length(r)
    subplot(nrows, ncols, i);
    % Use this line for non-robust correlations:
    %plot_correlation_samefig(r(i).dat, datno16.X);
    % Use this line for robust correlations:
    plot_correlation_samefig(r(i).dat, image_obj.X, [], 'k', 0, 1);
    [h,p] = corr(r(i).dat,image_obj.X)
    set(gca, 'FontSize', 12);
    xlabel('Brain');
    ylabel('behavior');
    title(' ');
end

