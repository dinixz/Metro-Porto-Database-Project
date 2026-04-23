from flask import abort, render_template, Flask
import logging
from database import Database

APP = Flask(__name__)
database = Database()

# Start page
@APP.route('/')
def index():
    stats = {}
    x = database.execute('SELECT COUNT(*) AS stops FROM stops').fetchone()
    stats.update(x)
    x = database.execute('SELECT COUNT(*) AS zones FROM zones').fetchone()
    stats.update(x)
    x = database.execute('SELECT COUNT(*) AS tickets FROM tickets').fetchone()
    stats.update(x)
    logging.info(stats)
    return render_template('index.html',stats=stats)

# Stops
@APP.route('/stops/')
def list_stops():
    stops = database.execute(
      '''
      SELECT stop_id, stop_name, zone_id 
      FROM stops
      ORDER BY stop_id
      ''').fetchall()
    return render_template('stop-list.html', stops=stops)

@APP.route('/stops/<int:id>/')
def get_stop(id):
  stop = database.execute(
      '''
      SELECT stop_id, stop_name, stop_lat, stop_lon, zone_id, concelho
      FROM stops  join zones  using(zone_id)
      WHERE stop_id = %s
      ''', id).fetchone()

  if stop is None:
     abort(404, 'Stop id {} does not exist.'.format(id))

  return render_template('stop.html', 
           stop=stop)

@APP.route('/stops/search/<expr>/')
def search_stop(expr):
  search = { 'expr': expr }
  expr = '%' + expr + '%'
  stops = database.execute(
      ''' 
      SELECT stop_id, stop_name
      FROM stops 
      WHERE stop_name LIKE %s
      ''', expr).fetchall()
  return render_template('stop-search.html',
           search=search,stops=stops)

# Zones
@APP.route('/zones/')
def list_zones():
    zones = database.execute('''
      SELECT zone_id, concelho 
      FROM zones
      ORDER BY concelho
    ''').fetchall()
    return render_template('zone-list.html', zones=zones    )

@APP.route('/zones/<expr>/')
def view_stops_by_zone(expr):
  zone = database.execute(
    '''
    SELECT zone_id, concelho
    FROM zones
    WHERE zone_id = %s 
    ''', expr).fetchone()

  if zone is None:
     abort(404, 'Zone id {} does not exist.'.format(expr))

  stops = database.execute(
    '''
    SELECT stop_id, stop_name
    FROM stops
    WHERE zone_id = %s
    ORDER BY stop_name
    ''', expr).fetchall()

  return render_template('zone.html', 
           zone=zone, stops=stops)
 
@APP.route('/zones/search/<expr>/')
def search_zone(expr):
  search = { 'expr': expr }
  # SQL INJECTION POSSIBLE! - avoid this!
  zones = database.execute(
      ' SELECT zone_id, concelho'
      ' FROM zones '
      ' WHERE zone_id LIKE \'%' + expr + '%\''
    ).fetchall()

  return render_template('zone-search.html', 
           search=search,zones=zones)

# Tickets
@APP.route('/tickets/')
def list_tickets():
    tickets = database.execute('''
      SELECT fare_id, price, currency_type 
      FROM tickets
      ORDER BY fare_id
    ''').fetchall()
    return render_template('ticket-list.html', tickets=tickets)

@APP.route('/tickets/<expr>/')
def get_ticket(expr):
  ticket = database.execute(
    '''
    SELECT fare_id, price, currency_type
    FROM tickets 
    WHERE fare_id = %s
    ''', expr).fetchone()

  if ticket is None:
     abort(404, 'Fare id {} does not exist.'.format(expr))

  return render_template('ticket.html', 
           ticket=ticket)

# ROUTES
@APP.route('/routes/')
def list_routes():
    routes = database.execute('''
      SELECT route_id, route_short_name, route_type
      FROM routes
      ORDER BY route_short_name
    ''').fetchall()
    return render_template('route-list.html', routes=routes)

@APP.route('/routes/<expr>/')
def get_route(expr):
  route = database.execute(
      '''
      SELECT route_id, route_short_name, route_long_name, route_type, route_color
      FROM routes
      WHERE route_id = %s
      ''', expr).fetchone()

  if route is None:
     abort(404, 'Route id {} does not exist.'.format(expr))

  return render_template('route.html', 
           route=route)

@APP.route('/routes/search/<expr>/')
def search_route(expr):
  search = { 'expr': expr }
  expr = '%' + expr + '%'
  routes = database.execute(
      ''' 
      SELECT route_id, route_long_name
      FROM routes 
      WHERE route_long_name LIKE %s
      ''', expr).fetchall()
  return render_template('routes-search.html',
           search=search,routes=routes)


# Trips
@APP.route('/trips/')
def list_trips():
    trips = database.execute('''
      SELECT fare_id, zonai, zonaf, price, currency_type
      FROM ticket_rules natural join tickets
      ORDER BY fare_id
    ''').fetchall()
    return render_template('trip-list.html', trips=trips)

@APP.route('/trips/search/<int:idi>/to/<int:idf>/')
def view_ticket_by_stops(idi,idf):
  stopi = database.execute(
    '''
    SELECT stop_name
    FROM stops
    WHERE stop_id = %s
    ''', idi).fetchone()

  if stopi is None:
     abort(404, 'Start Stop Id {} does not exist.'.format(idi))

  stopf = database.execute(
    '''
    SELECT stop_name
    FROM stops
    WHERE stop_id = %s
    ''', idf).fetchone()

  if stopf is None:
     abort(404, 'End Stop Id {} does not exist.'.format(idf))

  trips = database.execute(
    '''
    SELECT fare_id, price , currency_type, route_id
    FROM ((stops S1 join ticket_rules on(S1.zone_id=zonai)) join stops S2 on(S2.zone_id=zonaf)) join tickets using(fare_id)
    WHERE S1.stop_id = %s and S2.stop_id = %s
    ''', (idi,idf)).fetchall();
  return render_template('trip-search.html', 
           trips=trips, stopi=stopi, stopf=stopf)
          
