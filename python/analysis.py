import pandas as pd 
df = pd.read_excel("global_superstore_2016.xlsx")
print(df.head())
print(df.info())
print(df.describe())


df = df.drop_duplicates()
df = df.fillna(0)
print('Missing values:',df.isnull().sum().sum())
print('Duplicates values:', df.duplicated().sum())


result = df.groupby("Category")["Sales"].sum()
print(result)

sorted_data = df.sort_values(by=['Region','Sales'],
                             ascending=[True, False])
print   (sorted_data.head(10))

correlation = df.corr(numeric_only=True)
print(correlation)