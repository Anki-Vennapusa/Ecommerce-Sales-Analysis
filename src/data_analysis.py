import pandas as pd

# Load dataset
df = pd.read_csv("dataset/ecommerce_sales.csv")

# Display first five records
print("\nFirst Five Records:")
print(df.head())

# Display dataset information
print("\nDataset Information:")
print(df.info())

# Display dataset shape
print("\nDataset Shape:")
print(df.shape)

# Display column names
print("\nColumn Names:")
print(df.columns.tolist())

# 1. Check missing values
# Data Quality Summary

print("\n1. TOTAL MISSING VALUES:")
print(df.isnull().sum().sum())

print("\n2. TOTAL DUPLICATE RECORDS:")
print(df.duplicated().sum())

print("\n3. MINIMUM SALES:")
print(df["Sales"].min())

print("\n4. MAXIMUM SALES:")
print(df["Sales"].max())

print("\n5. AVERAGE SALES:")
print(df["Sales"].mean())