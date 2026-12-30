import pandas as pd

df = pd.read_csv("data/netflix_countries.tsv", sep="\t", dtype=str, keep_default_na=False)

print(df.shape)
print(df.columns.tolist())
print(df.head())
print(df["week"].min(), df["week"].max())
print(df["country_name"].nunique())