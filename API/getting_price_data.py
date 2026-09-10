import matplotlib
matplotlib.use('Agg')
import io
from flask import Flask, request, jsonify, send_file
from datetime import datetime, timedelta
import yfinance as yf

app = Flask(__name__)

import yfinance as yf

import yfinance as yf
from datetime import datetime, timedelta

def get_stock_prices(ticker, start_date, end_date):
    try:
        # Fetch stock data using the Yahoo Finance API
        stock_data = yf.download(ticker, start=start_date, end=end_date)
        return stock_data
    except Exception as e:
        print(f"Error fetching data for {ticker}: {e}")
        return None

# def main():
#     # Specify the date range for the data to be retrieved
#     end_date = datetime.now().strftime('%Y-%m-%d')
#     start_date = (datetime.now() - timedelta(days=5*365)).strftime('%Y-%m-%d')

#     # Fetch missing data for the last 5 years for the relevant stock
#     ticker_symbol = 'KCHOL.IS'
#     stock_data = get_stock_prices(ticker_symbol, start_date, end_date)

    

# # Usage example
# girilen_hisse_adi = 'KCHOL.IS'
# prices = main()

# if prices is not None:
#     print(prices)
# else:
#     print("No data available for the specified stock.")



@app.route('/getprice', methods=['GET'])
def data():
    end_date = datetime.now().strftime('%Y-%m-%d')
    start_date = (datetime.now() - timedelta(days=5*365)).strftime('%Y-%m-%d')
    stock_symbol = request.args['sy']
    chart_bytes = get_stock_prices(stock_symbol, start_date, end_date)
    if chart_bytes is not None and not chart_bytes.empty:
        # Round each close price to three decimal places and return as a list of tuples (date, close_price)
        close_prices_with_dates = [(date.strftime('%Y-%m-%d'), close) for date, close in zip(chart_bytes.index, chart_bytes['Close'].round(3))]
        formatted_data = [{'date': date, 'value': value} for date, value in close_prices_with_dates]
        return jsonify(formatted_data)

    else:
        return None






if __name__ == '__main__':
    # Change the following line to use either "10.0.2.2" or "10.1.1.1"
    app.run(host='0.0.0.0', port=5000)  # You can change the port as needed


