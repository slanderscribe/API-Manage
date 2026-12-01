from fastapi import FastAPI, HTTPException

app = FastAPI(title="API-Manage Sample Backend")

# Sample records shaped like the data a trading bot produces.
# No real market data or trades are involved.
RECORDS = [
    {
        "id": 1,
        "symbol": "ETH-USD",
        "record_type": "price_snapshot",
        "price": 3120.55,
        "timestamp": "2026-12-01T09:00:00-05:00",
    },
    {
        "id": 2,
        "symbol": "ETH-USD",
        "record_type": "signal",
        "signal": "breakout_long",
        "timestamp": "2026-12-01T09:05:00-05:00",
    },
    {
        "id": 3,
        "symbol": "BTC-USD",
        "record_type": "price_snapshot",
        "price": 91250.10,
        "timestamp": "2026-12-01T09:00:00-05:00",
    },
    {
        "id": 4,
        "symbol": "BTC-USD",
        "record_type": "signal",
        "signal": "no_trade",
        "timestamp": "2026-12-01T09:10:00-05:00",
    },
]


@app.get("/health")
def health():
    """Simple check that the service is running."""
    return {"status": "ok"}


@app.get("/records")
def list_records():
    """Return all sample records."""
    return {"count": len(RECORDS), "records": RECORDS}


@app.get("/v2/records")
def list_records_v2():
    """Version 2 of the list endpoint. Renames 'price' to 'price_usd'."""
    records = []
    for record in RECORDS:
        item = dict(record)
        if "price" in item:
            item["price_usd"] = item.pop("price")
        records.append(item)
    return {"api_version": 2, "count": len(records), "records": records}


@app.get("/records/{record_id}")
def get_record(record_id: int):
    """Return one sample record by ID."""
    for record in RECORDS:
        if record["id"] == record_id:
            return record
    raise HTTPException(status_code=404, detail="Record not found")
