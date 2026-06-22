// ============================================================
// POWER QUERY — CUSTOM SORT-ORDER COLUMNS
// Built via: Add Column > Add Conditional Column
//
// Purpose: forces categorical fields (which have no natural
// alphabetical order) to display in logical order on charts
// and matrices, by giving each category a numeric rank that
// the actual category field is then sorted by (Column Tools >
// Sort by Column) back in the report view.
// ============================================================

// --- Risk_Band_Sort ---
// Forces Churn_Risk_Band to display as Low, Medium, High
// instead of alphabetical (High, Low, Medium)
if [Churn_Risk_Band] = "Low" then 1
else if [Churn_Risk_Band] = "Medium" then 2
else if [Churn_Risk_Band] = "High" then 3
else null

// --- Age_Band_Sort ---
// Forces Age_Band to display in actual age order
// (<30, 30-39, 40-49, 50-59, 60+) instead of alphabetical
if [Age_Band] = "<30" then 1
else if [Age_Band] = "30-39" then 2
else if [Age_Band] = "40-49" then 3
else if [Age_Band] = "50-59" then 4
else if [Age_Band] = "60+" then 5
else null

// --- Utilization_sort ---
// Forces Utilisation_Category to display None > Low > Moderate > High
// instead of alphabetical
if [Utilisation_Category] = "None (0%)" then 1
else if [Utilisation_Category] = "Low (0-30%)" then 2
else if [Utilisation_Category] = "Moderate (30-70%)" then 3
else if [Utilisation_Category] = "High (70-100%)" then 4
else null

// --- Value_class_sort ---
// Forces Customer_Value_Class to display Low Value > Mid Value > High Value
// instead of alphabetical
if [Customer_Value_Class] = "Low Value" then 1
else if [Customer_Value_Class] = "Mid Value" then 2
else if [Customer_Value_Class] = "High Value" then 3
else null
