"""Independent workbook reconciliation; no fabricated results."""
import argparse
import json
from pathlib import Path
import pandas as pd

def audit(df):
    df = df.copy()
    df.columns = df.columns.str.strip()
    required = ["Row ID", "Order ID", "Customer ID", "Order Date", "Sales", "Profit", "Quantity", "Discount"]
    if missing := set(required) - set(df.columns):
        raise ValueError(f"Missing columns: {sorted(missing)}")
    if df[required].isna().any().any() or df["Row ID"].duplicated().any():
        raise ValueError("Missing required values or duplicate Row ID.")
    for c in ["Sales", "Profit", "Quantity", "Discount"]:
        df[c] = pd.to_numeric(df[c], errors="raise")
    df["Order Date"] = pd.to_datetime(df["Order Date"], errors="raise")
    sales = df["Sales"].sum()
    profit = df["Profit"].sum()
    orders = df["Order ID"].nunique()
    customers = df["Customer ID"].nunique()
    repeat = (df.groupby("Customer ID")["Order ID"].nunique() > 1).sum()
    losses = df.loc[df["Profit"] < 0, "Profit"]
    ratio = lambda a, b: float(a / b) if b else None
    result = {
        "order_lines": len(df), "sales": float(sales), "profit": float(profit),
        "margin": ratio(profit, sales), "orders": int(orders), "customers": int(customers),
        "units": int(df["Quantity"].sum()), "aov": ratio(sales, orders),
        "repeat_customers": int(repeat), "repeat_share": ratio(repeat, customers),
        "loss_lines": len(losses), "loss_amount": float(-losses.sum()),
        "first_order_date": str(df["Order Date"].min().date()),
        "last_order_date": str(df["Order Date"].max().date()),
    }
    yearly = df.groupby(df["Order Date"].dt.year).agg(
        Sales=("Sales", "sum"), Profit=("Profit", "sum"), Orders=("Order ID", "nunique")
    )
    result["yearly"] = [{"year": int(y), "sales": float(r.Sales), "profit": float(r.Profit),
                         "orders": int(r.Orders)} for y, r in yearly.iterrows()]
    return result

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("workbook", type=Path)
    args = p.parse_args()
    result = audit(pd.read_excel(args.workbook, sheet_name="Orders"))
    output = Path(__file__).resolve().parents[1] / "reports" / "source_audit.json"
    output.parent.mkdir(exist_ok=True)
    output.write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(json.dumps(result, indent=2))
    print(f"Saved: {output}")
