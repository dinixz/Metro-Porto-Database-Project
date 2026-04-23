import pymysql
import logging

class Database:
  CONFIG = {
    'HOST': 'localhost',
    'DB': 'dados',
    'USER': 'root',
    'PASSWORD': 'Dinileo13.mysql',
    'CHARSET': 'utf8mb4'
  }

  def __init__(self):
      self.connection = None

  def connect(self):
      try:
          self.connection = pymysql.connect(
              host=self.CONFIG.get('HOST', 'localhost'),
              user=self.CONFIG['USER'],
              password=self.CONFIG['PASSWORD'],
              database=self.CONFIG['DB'],
              charset=self.CONFIG['CHARSET'],
              cursorclass=pymysql.cursors.DictCursor,
          )
          logging.info("Connected to database.")
      except Exception as e:
          logging.error(f"Connection failed: {e}.")

  def execute(self, sql, args=None):
      # We create a fresh cursor for every query to be safe
      with self.connection.cursor() as cursor:
          cursor.execute(sql, args)
          return cursor

  def close(self):
      if self.connection:
          self.connection.close()