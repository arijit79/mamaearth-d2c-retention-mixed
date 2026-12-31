import pandas as pd
df = pd.read_csv("data/mamaearth_d2c_retention_mixed_cleaned.csv", parse_dates=["date"])
print(df.groupby("product_line").agg(records=("record_id","count"), total=("order_value_inr","sum"), flag_rate=("second_order_placed","mean")).sort_values("total",ascending=False))
print(df.set_index("date").resample("M")["order_value_inr"].sum())
print("Correlation:", df[["order_value_inr","days_between_orders"]].corr().iloc[0,1])
