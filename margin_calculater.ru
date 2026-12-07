def calculate_pricing(cost_price: float, retail_price: float) -> dict:
    """Calculates markup percentage and gross margin for retail goods."""
    if cost_price <= 0 or retail_price <= 0:
        raise ValueError("Prices must be greater than zero.")
    
    profit = retail_price - cost_price
    markup_percent = (profit / cost_price) * 100
    margin_percent = (profit / retail_price) * 100
    
    return {
        "profit": round(profit, 2),
        "markup_percent": round(markup_percent, 2),
        "margin_percent": round(margin_percent, 2)
    }

if __name__ == "__main__":
    result = calculate_pricing(cost_price=150.0, retail_price=210.0)
    print(f"Profit: {result['profit']} | Markup: {result['markup_percent']}% | Margin: {result['margin_percent']}%")
