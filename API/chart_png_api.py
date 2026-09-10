import matplotlib
matplotlib.use('Agg')
import io
from flask import Flask, request, jsonify, send_file
from datetime import datetime, timedelta
import yfinance as yf
import matplotlib.pyplot as plt
from prophet import Prophet
import pandas as pd
from statsmodels.tsa.arima.model import ARIMA

app = Flask(__name__)


def get_stock_prices(stock_symbol, days):
    end_date = datetime.now().strftime('%Y-%m-%d')
    
    start_date = (datetime.now() - timedelta(days=days)).strftime('%Y-%m-%d')

    stock_data = yf.download(stock_symbol, start=start_date, end=end_date)

    price_data = stock_data['Close'].tolist()

    return price_data

def generate_moving_average_chart(stock_symbol):
    end_date = datetime.today().date()
    start_date = end_date - timedelta(days=180)

    prices = yf.download(stock_symbol, start=start_date, end=end_date)

    prices['SMA_20'] = prices['Close'].rolling(window=20).mean()
    prices['SMA_100'] = prices['Close'].rolling(window=100).mean()

    prices['Signal'] = 0  
    prices.loc[prices['SMA_20'] > prices['SMA_100'], 'Signal'] = 1
    prices.loc[prices['SMA_20'] < prices['SMA_100'], 'Signal'] = -1

    prices['Position'] = prices['Signal'].diff()
    prices.dropna(inplace=True)

    plt.figure(figsize=(12, 6))
    plt.plot(prices.index, prices['Close'], label='Price', alpha=0.8)
    plt.plot(prices.index, prices['SMA_20'], label='20-Day Moving Average', alpha=0.8)
    plt.plot(prices.index, prices['SMA_100'], label='100-Day Moving Average', alpha=0.8)

    plt.plot(prices[prices['Position'] == 1].index, prices['SMA_20'][prices['Position'] == 1], '^', markersize=12, color='g', label='Buy Signal', lw=0)
    plt.plot(prices[prices['Position'] == -1].index, prices['SMA_20'][prices['Position'] == -1], 'v', markersize=12, color='r', label='Sell Signal', lw=0)

    plt.title(f"Stock Prices and Buy/Sell Signals ({stock_symbol})")
    plt.xlabel("Date")
    plt.ylabel("Price")
    plt.legend()
    plt.xticks(rotation=45)  
    plt.tight_layout()  
    chart_stream = io.BytesIO()
    plt.savefig(chart_stream, format='png')
    chart_stream.seek(0)

    plt.close()

    return chart_stream


@app.route('/getprice', methods=['GET'])
def data():
    stock_symbol = request.args['sy']
    day = request.args['day']
    d = {}
    chart_bytes = get_stock_prices(stock_symbol,day)
    d['prices'] = chart_bytes

    return jsonify(d)



@app.route('/stock_chart', methods=['GET'])
def get_stock_chart2():
    stock_symbol = request.args['sy']

    end_date = datetime.today().date()
    start_date = end_date - timedelta(days=180)

    chart_bytes = generate_moving_average_chart(stock_symbol)

    return send_file(chart_bytes, mimetype='image/png', as_attachment=True, download_name=f'{stock_symbol}_stock_chart.png')



if __name__ == '__main__':
    # Change the following line to use either "10.0.2.2" or "10.1.1.1"
    app.run(host='0.0.0.0', port=5000)  # You can change the port as needed





    