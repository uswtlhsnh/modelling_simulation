% Clean and Prep environment
clear; clc; close all;

% --- 1. Data Setup (Table 1: Programme Ratings) ---
programmes = {'Pure Sciences', 'Applied Sciences', 'Engineering', 'Accounting', 'Management', 'Arts'};
factors_labels = {'Interest', 'Exam Results', 'Career', 'Location', 'Fees', 'Explore'};

% Default Ratings (Table 1)
factors = [5, 5, 3, 3, 4, 2;
           4, 5, 4, 3, 3, 3;
           4, 5, 5, 2, 5, 2;
           3, 4, 4, 4, 4, 2;
           3, 3, 3, 5, 3, 3;
           2, 3, 2, 4, 2, 4];

% --- 2. Weights Setup (Table 2: Aiman's Priorities) ---
weights = [0.30, 0.20, 0.25, 0.10, 0.10, 0.05];

% --- 3. Interactive Input Dialog ---
mode_choice = questdlg('Welcome to Aiman Choice Model. Please Select Mode:', ...
                       'Simulation Tool', ...
                       'Use Default Data', 'Manual Input', 'Use Default Data');

if strcmp(mode_choice, 'Manual Input')
    for i = 1:length(programmes)
        prompt = strcat(factors_labels, ' (1-5):');
        dlg_title = ['Input Ratings for: ', programmes{i}];
        def_vals = arrayfun(@num2str, factors(i,:), 'UniformOutput', false);

        user_input = inputdlg(prompt, dlg_title, 1, def_vals);

        if isempty(user_input)
            msgbox('Operation Cancelled. Using defaults.', 'Notice');
            break;
        end
        factors(i,:) = str2double(user_input)';
    end
end

% --- 4. Math Logic: Multinomial Logit (MNL) ---
V = factors * weights';
exp_V = exp(V);
probabilities = exp_V / sum(exp_V);

% --- 5. Prediction Logic ---
[max_p, idx] = max(probabilities);
predicted_programme = programmes{idx};
confidence = max_p * 100;

% --- 6. Visualization---
figure('Name', 'MNL Prediction Results', 'Color', [1 1 1]);

h = bar(probabilities, 'FaceColor', [1.0, 0.75, 0.8], 'EdgeColor', [0.8, 0.5, 0.6]);

set(gca, 'XTickLabel', programmes, 'FontSize', 10);
ylabel('Probability (0.0 - 1.0)');
title(['Model Prediction: ', predicted_programme]);
grid on;

% Tambah percentage text (Bold & Clean)
for i = 1:length(probabilities)
    text(i, probabilities(i), sprintf('%.1f%%', probabilities(i)*100), ...
         'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', ...
         'FontWeight', 'bold', 'Color', [0.4, 0.2, 0.2]);
end

% --- 7. Final Interactive Result Prompt ---
result_text = sprintf(['ANALYSIS COMPLETE\n\n', ...
                       'Predicted Program Choice: %s\n', ...
                       'Highest Probability: %.2f%%'], ...
                       predicted_programme, confidence);

msgbox(result_text, 'Final Prediction Result');

% Print to command window
fprintf('\n====================================\n');
fprintf('Prediction: %s\n', predicted_programme);
fprintf('Probability: %.2f%%\n', confidence);

