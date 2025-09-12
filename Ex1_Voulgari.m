% Exercise 1 

% Define the data: 
observed = [41, 47]; 
total = sum(observed);
expected = [0.5, 0.5] * total;

% Perform Chi-square test:
chi_square_stat = sum((observed - expected).^2 ./ expected); % Calculate chi-square statistic
degrees_of_freedom = length(observed) - 1; % Degrees of freedom (categories - 1)

% Results
fprintf('Results:\n');
fprintf('Chi-square statistic: %.4f\n', chi_square_stat);
fprintf('Degrees of freedom: %d\n', degrees_of_freedom);

% Exercise 2

% Define the data - test scores before and after the method
before = [64, 52, 58, 73, 54, 82, 77, 81, 78, 59, 58, 54];
after = [61, 66, 60, 66, 61, 85, 88, 81, 72, 63, 66, 55];

% Calculate differences
differences = after - before;

% Lilliefors test for normality
[h_diff,p_diff,lstat,cv] = lillietest(differences); % a=0.05

% Display the results
disp(["Hypothesis:", h_diff]);
disp(["p-value:", p_diff]);

% Q-Q plot for differences
qqplot(differences);
title('Q-Q Plot of Differences');
xlabel('Theoretical Quantiles');
ylabel('Sample Quantiles');

% Paired t-test
[h_ttest, p_ttest, ci, stats] = ttest(after, before);

% Display statistics
disp('Paired t-test results:');
disp(['p-value: ', num2str(p_ttest)]);
disp(['t-statistic: ', num2str(stats.tstat)]);
disp(['Degrees of freedom: ', num2str(stats.df)]);
disp(['Confidence Interval: [', num2str(ci(1)), ', ', num2str(ci(2)), ']']);

% Exercise 3

% Data for each group
new_cream = [44, 37, 81, 62, 32, 42, 47, 41, 49, 38];
most_sales = [22, 30, 25, 30, 15, 31, 40, 48, 32];
placebo = [17, 19, 24, 49, 18, 48, 33, 22];

% Perform Lilliefors test
[h1,p1,lstat1,cv1] = lillietest(new_cream); % a=0.05;
[h2,p2,lstat2,cv2] = lillietest(most_sales); % a=0.05;
[h3,p3,lstat3,cv3] = lillietest(placebo); % a=0.05;

% Display results
disp('Lilliefors Test Results:');
disp(['New Cream: h = ', num2str(h1), ', p = ', num2str(p1)]);
disp(['Most Sales: h = ', num2str(h2), ', p = ', num2str(p2)]);
disp(['Placebo: h = ', num2str(h3), ', p = ', num2str(p3)]);

% Generate Q-Q plots
figure;
subplot(1, 3, 1); qqplot(new_cream); title('New Cream');
subplot(1, 3, 2); qqplot(most_sales); title('Most Sales');
subplot(1, 3, 3); qqplot(placebo); title('Placebo');

% Pad the groups with NaN to have the same length (9 in this case)
max_len = max([length(new_cream), length(most_sales), length(placebo)]);
new_cream = [new_cream, NaN(1, max_len - length(new_cream))];
most_sales = [most_sales, NaN(1, max_len - length(most_sales))];
placebo = [placebo, NaN(1, max_len - length(placebo))];

% Combine the groups into a single matrix
groups = [new_cream; most_sales; placebo]';

% Perform the Bartlett test (or similar) for equal variances
[p_bar, stats_bar] = vartestn(groups);

% Perform one-way ANOVA
[p_an, tbl, stats] = anova1(groups);

% Display results
disp(['p-value from ANOVA: ', num2str(p_an)]);

% Exercise 4

% Reaction times for right and left visual fields
right_visual_field = [325, 485, 503, 377, 419, 348, 479, 438, 679, 702, 599, 457, 651, 659];
left_visual_field = [325, 517, 509, 357, 450, 345, 546, 448, 677, 976, 611, 475, 709, 657];

figure;
hold on;
qqplot(right_visual_field, left_visual_field);
title("Q-Q plot")
hold off;

% Perform Wilcoxon Signed-Rank Test
[p, h] = signrank(right_visual_field, left_visual_field); %alpha = 0.1

disp("Results");
disp(["Hypothesis", h]);
disp(["p-value", p]);

% Exercise 5 

% Given values 
sample_mean = 140; 
population_mean = 160; 
std_dev = 40; 
sample_size = 80; 

% Permorm z-test
[h,p,ci,zval] = ztest(population_mean,std_dev,sample_size);

% Display results
disp(['Hypothesis test result (h): ', num2str(h)]);
disp(['p-value: ', num2str(p)]);
disp(['Confidence Interval: [', num2str(ci(1)), ', ', num2str(ci(2)), ']']);
disp(['z-value: ', num2str(zval)]);