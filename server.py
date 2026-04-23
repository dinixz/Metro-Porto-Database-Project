import logging
from app import APP, database

if __name__ == '__main__':
    database.connect()

    logging.basicConfig(level=logging.INFO,
                    format='%(asctime)s - %(levelname)s - %(message)s',
                    datefmt='%Y-%m-%d %H:%M:%S')

    APP.run(host='0.0.0.0', port=5000, debug=True)