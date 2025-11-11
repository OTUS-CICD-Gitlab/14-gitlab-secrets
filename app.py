import os
from fastapi import FastAPI, HTTPException
from sqlalchemy import create_engine, text
from sqlalchemy.exc import SQLAlchemyError

app = FastAPI(title="Demo App")

# Эти переменные будут установлены из Vault через GitLab CI
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_NAME = os.getenv("DB_NAME", "demo")

# Создаем URL подключения к базе данных
DATABASE_URL = f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}/{DB_NAME}"

@app.get("/")
async def healthcheck():
    """
    Health check endpoint
    """
    return {"status": "ok"}

@app.get("/check-db")
async def check_db():
    """
    Database connection check
    """
    try:
        # Пробуем создать подключение к базе данных
        engine = create_engine(DATABASE_URL)
        with engine.connect() as connection:
            result = connection.execute(text("SELECT 1"))
            print(result.fetchone())
            return {"status": "success", "message": "Database connection successful"}
    except SQLAlchemyError as e:
        raise HTTPException(status_code=500, detail=str(e))
