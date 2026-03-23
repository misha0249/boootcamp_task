import pandas as pd

# Load dataset
df = pd.read_csv('Sample - Superstore.csv')

# Display first 5 rows
print(df.head())

# Check missing values
print(df.isnull().sum())

# Drop missing values
df = df.dropna()

# Filter data (Sales > 1000)
filtered = df[df['Sales'] > 1000]
print(filtered.head())

# Group by Category and sum Sales
grouped = df.groupby('Category')['Sales'].sum()
print(grouped)

# Create Cost and New Profit columns
df['Cost'] = df['Sales'] - df['Profit']
df['New_Profit'] = df['Sales'] - df['Cost']
print(df[['Sales', 'Cost', 'New_Profit']].head())

# Sort by Sales (descending)
sorted_df = df.sort_values(by='Sales', ascending=False)
print(sorted_df.head())

# Save cleaned dataset
df.to_csv("cleaned_sales_data.csv", index=False)