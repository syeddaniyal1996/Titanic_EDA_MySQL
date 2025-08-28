# Titanic_EDA_MySQL
The Titanic dataset, when imported into MySQL, provides structured passenger data including demographics, ticket details, class, fares, and survival status. Using SQL, the dataset can be cleaned, transformed, and analyzed to handle missing values, standardize formats, and uncover survival patterns through exploratory data analysis (EDA).

# Insights from the Dataset

Survival Rate → The majority of passengers did not survive, with survival linked strongly to passenger class and gender.

Passenger Class → 3rd class had the highest number of passengers but the lowest survival rates; 1st class had fewer passengers but much higher chances of survival.

Gender Distribution → Women had higher survival rates compared to men (reflecting the “women and children first” policy).

Age Factor → Many missing age values were found; however, younger passengers (children) had slightly better chances of survival.

Family Size → Passengers traveling with small family groups (1–2 relatives) survived more often compared to those alone or in large groups.

Fare Analysis → Higher fares were associated with 1st class and also correlated with better survival chances.

Embarkation Ports → Most passengers boarded from Southampton, but Cherbourg passengers had higher survival rates.

Cabin Data → Majority of cabin values were missing, limiting cabin-based insights.

# Recommendations

Handle Missing Values Properly → Columns like Age and Cabin should be imputed (statistically or using median/mode) instead of deleting rows to avoid data loss.

Standardize Categorical Data → Ensure consistent formatting of columns like Gender and Embarked to maintain clean, analyzable categories.

Use Feature Engineering → The Ticket and Name columns can be further processed to create new meaningful features (e.g., family size, honorific titles like Mr/Mrs/Miss).

Outlier Detection → Fare column contains extreme values — treat outliers to avoid skewed averages.

Improve Data Documentation → Maintain a data dictionary after cleaning to clearly define renamed/standardized columns for future reference.
