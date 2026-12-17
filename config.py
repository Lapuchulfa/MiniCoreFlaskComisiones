import os
from dotenv import load_dotenv

load_dotenv(override=True)

class config:
    
    DB_HOST = os.environ.get('DB_HOST')
    DB_PORT = int(os.environ.get("DB_PORT", 18799))
    DB_USER = os.environ.get("DB_USER", "root")
    DB_PASSWORD = os.environ.get("DB_PASSWORD", "")
    DB_NAME = os.environ.get("DB_NAME", "Minicore_Comisiones")
    SECRET_KEY=os.environ.get("SECRET_KEY")