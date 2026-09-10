
from datetime import datetime, timedelta
import matplotlib
import yfinance as yf
import matplotlib.pyplot as plt
matplotlib.use('Agg')
from prophet import Prophet
import io
from flask import Flask, jsonify, request, send_file
from statsmodels.tsa.arima.model import ARIMA
from sklearn.linear_model import LinearRegression
import pandas as pd
import requests
from bs4 import BeautifulSoup
import re
from selenium import webdriver
from selenium.webdriver.common.by import By
import time
from transformers import AutoTokenizer, AutoModelForSequenceClassification
import torch

app = Flask(__name__)
app.config['DEBUG'] = True

def handle_api_request(stock_symbol, start_date, selected_model):

    if start_date == '1':
        start_date_value = 0
    elif start_date == '2':
        start_date_value = 1
    elif start_date == '3':
        start_date_value = 2
    elif start_date == '4':
        start_date_value = 4
    else:
        start_date_value = 0

    if selected_model == "model-1":
        return plot_stock_price_forecast0(stock_symbol, start_date_value)
    elif selected_model == "model-2":
        return plot_stock_price_forecast1(stock_symbol, start_date_value)
    elif selected_model == "model-3":
        return plot_stock_price_forecast2(stock_symbol, start_date_value)
    else:
        return plot_stock_price_forecast0(stock_symbol, start_date_value)


def plot_stock_price_forecast1(symbol, start_date):
    start_date_options = [datetime.now() - timedelta(days=i*30) for i in [60, 48, 36, 24, 12]]
    selected_start_date = start_date_options[int(start_date)].strftime("%Y-%m-%d")
    print(selected_start_date)
    end_date = (datetime.now() - timedelta(days=1)).strftime("%Y-%m-%d")
    data = yf.download(symbol, start=selected_start_date, end=end_date)
    data = data.asfreq("D")

    prices = data["Close"]

    model = ARIMA(prices, order=(5, 1, 0))
    results = model.fit()

    forecast_steps = 90
    forecast = results.get_forecast(steps=forecast_steps)

    plt.figure(figsize=(10, 6))
    plt.plot(prices.index, prices.values, label="Historical")
    plt.plot(forecast.summary_frame()["mean"], color="red", label="Forecast")
    plt.fill_between(forecast.summary_frame().index,
                     forecast.summary_frame()["mean_ci_lower"],
                     forecast.summary_frame()["mean_ci_upper"],
                     color="gray", alpha=0.3, label="Price Range")
    plt.title(f"{symbol[:-3]} Stock Price Forecast")
    plt.xlabel("Date")
    plt.ylabel("Price (TRY)")
    plt.legend()

    chart_stream = io.BytesIO()
    plt.savefig(chart_stream, format='png')
    chart_stream.seek(0)
    plt.close()

    return chart_stream




def plot_stock_price_forecast0(symbol, start_date):
    start_date_options = [datetime.now() - timedelta(days=i*30) for i in [60, 48, 36, 24, 12]]
    selected_start_date = start_date_options[int(start_date)].strftime("%Y-%m-%d")

    end_date = (datetime.now() - timedelta(days=1)).strftime("%Y-%m-%d")
    data = yf.download(symbol, start=selected_start_date, end=end_date)

    # Extract "Close" prices
    prices = data["Close"]

    # Reset index and rename columns for Prophet compatibility
    prices = prices.reset_index()
    prices = prices.rename(columns={"Date": "ds", "Close": "y"})

    # Create and fit Prophet model
    model = Prophet()
    model.fit(prices)

    # Make predictions for the next three months
    future = model.make_future_dataframe(periods=90)
    forecast = model.predict(future)

    # Plot the predicted values
    plt.figure(figsize=(10, 6))
    plt.plot(prices["ds"], prices["y"], label="Historical")
    plt.plot(forecast["ds"], forecast["yhat"], color="red", label="Forecast")
    plt.fill_between(forecast["ds"], forecast["yhat_lower"], forecast["yhat_upper"], color="gray", alpha=0.3, label="Price Range")
    plt.title(f"{symbol[:-3]} Stock Price Forecast")
    plt.xlabel("Date")
    plt.ylabel("Price (TRY)")
    plt.legend()

    # Save the plot to a BytesIO object
    chart_stream = io.BytesIO()
    plt.savefig(chart_stream, format='png')
    chart_stream.seek(0)
    plt.close()

    return chart_stream


def plot_stock_price_forecast2(symbol, start_date):
    start_date_options = [datetime.now() - timedelta(days=i*30) for i in [60, 48, 36, 24, 12]]
    selected_start_date = start_date_options[int(start_date)].strftime("%Y-%m-%d")

    end_date = (datetime.now() - timedelta(days=1)).strftime("%Y-%m-%d")
    data = yf.download(symbol, start=selected_start_date, end=end_date)

    prices = data["Close"]

    prices = prices.reset_index()
    prices = prices.rename(columns={"Date": "ds", "Close": "y"})

    prices["ds_numeric"] = pd.to_numeric(prices["ds"])

    model = LinearRegression()
    model.fit(prices[["ds_numeric"]], prices["y"])

    future_dates = pd.date_range(start=prices["ds"].max(), periods=90, freq="D")[1:]
    future_numeric_dates = pd.to_numeric(pd.Series(future_dates))
    future_predictions = model.predict(future_numeric_dates.values.reshape(-1, 1))

    plt.figure(figsize=(10, 6))
    plt.plot(prices["ds"], prices["y"], label="Historical", color="blue")
    plt.plot([prices["ds"].iloc[-1]] + list(future_dates), [prices["y"].iloc[-1]] + list(future_predictions), label="Prediction", color="red")
    plt.title(f"{symbol[:-3]} Stock Price Forecast")
    plt.xlabel("Date")
    plt.ylabel("Price (TRY)")
    plt.legend()

    chart_stream = io.BytesIO()
    plt.savefig(chart_stream, format='png')
    chart_stream.seek(0)
    plt.close()

    return chart_stream


# @app.route('/az', methods=['GET'])
# def azdim():
#     # İstekten 'sy' parametresini al
#     sy = request.args.get('sy')

#     if sy is None:
#         return jsonify({'error': 'Parametre "sy" eksik'}), 400

#     try:
#         # YFinanceden fiyat bilgisini çek
#         stock_data = yf.Ticker(sy)
#         current_price = stock_data.history(period='1d')['Close'].iloc[-1]
        
#         # Yüzdelik değişim hesapla
#         try:
#             # Try to get 2-day historical data
#             previous_close = stock_data.history(period='2d')['Close'].iloc[-2]
#         except IndexError:
#             # If there's an IndexError, set previous_close to 1
#             previous_close = 1

#         percent_change = ((current_price - previous_close) / previous_close) * 100

#         # Sonuçları map olarak döndür
#         result = {
#             'symbol': sy,
#             'current_price': current_price,
#             'percent_change': percent_change
#         }

#         return jsonify(result), 200

#     except Exception as e:
#         return jsonify({'error': f'Hata oluştu: {str(e)}'}), 500

    
@app.route('/stock_chart', methods=['GET'])
def get_stock_chart2():
    stock_symbol = request.args['sy']
    start_date = request.args['sd']
    selected_model = request.args['sm']

    chart_bytes = handle_api_request(stock_symbol, start_date,selected_model)

    return send_file(chart_bytes, mimetype='image/png', as_attachment=True, download_name=f'{stock_symbol}_stock_chart.png')

def finansal_veri_cek(symbol):
    try:
        data = yf.download(symbol, period="1mo")
        if data.empty:
            return None
        else:
            son_kapanis = data['Close'].iloc[-1]
            degisim = ((son_kapanis - data['Close'].iloc[-2]) / data['Close'].iloc[-2]) * 100
            return {"symbol": symbol, "price": son_kapanis, "change": f"{degisim:.2f}%"}
    except Exception as e:
        return {"error": str(e)}

@app.route('/getprice', methods=['GET'])
def get_price():
    usdt = finansal_veri_cek('TRY=X')
    usdg = finansal_veri_cek('GC=F')
    finansal_veriler = {
        'USD/TRY': usdt,
        'EUR/TRY': finansal_veri_cek('EURTRY=X'),
        'EUR/USD': finansal_veri_cek('EURUSD=X'),
        'Dollar Index': finansal_veri_cek('DX-Y.NYB'),
        'S&P 500': finansal_veri_cek('^GSPC'),
        'DAX': finansal_veri_cek('^GDAXI'),
        'Bitcoin': finansal_veri_cek('BTC-USD'),
        'BIST-100': finansal_veri_cek('XU100.IS'),
        'Brent (USD/Barrel)': finansal_veri_cek('BZ=F'),
        'Gold (USD/Ounce)': usdg,
        'Gram of Gold': finansal_veri_cek('BZ=F')
    }

    result = {}
    for key, value in finansal_veriler.items():
        if value is not None:
            result[key] = value
        else:
            result[key] = {"error": "Geçmiş veri bulunamadı."}

    return jsonify(result)


#Sales-Changes
@app.route('/get_string1', methods=['GET'])
def get_string():
    stock_symbol = request.args['sy']
    data = scrape_company_data(stock_symbol)
    

    # Extracting Sales and Change for THYAO
    sales_and_change_thyao = get_specific_data(data, "Satışlar")
    # Extracting Change Percentage for THYAO
    change_percentage_thyao = get_change_percentage(data, "Satışlar")

    # Create a dictionary to store the extracted data
    extracted_data = {
        "Sales_and_Change": sales_and_change_thyao,
        "Change_Percentage": change_percentage_thyao,
        "data": data
    }

    # Return the extracted data as JSON
    return jsonify(extracted_data)


@app.route('/get_string2', methods=['GET'])
def get_string2():
    stock_symbol = "THYAO"  # Replace with the stock symbol from your application
    result = analyze_stock_news(stock_symbol)
    return jsonify(result)


def format_data(text):
    # Regular expression to add space after '2023/9' or '2022/9'
    formatted_text = re.sub(r"(2023/9|2022/9)", r"\1 ", text)
    # Regular expression to add space before '2023/9' or '2022/9' if it is immediately preceded by digits
    formatted_text = re.sub(r"(\d)(2023/9|2022/9)", r"\1 \2", formatted_text)
    # Regular expression to format 'Değişim %'
    formatted_text = re.sub(r"Değişim%", "Değişim %", formatted_text)
    # Regular expression to add space before 'Değişim' if it is immediately preceded by digits
    formatted_text = re.sub(r"(\d)(Değişim)", r"\1 \2", formatted_text)
    return formatted_text


def scrape_company_data(ticker):
    url = f"https://fintables.com/sirketler/{ticker}"
    response = requests.get(url)
    soup = BeautifulSoup(response.content, 'html.parser')

    data = {}
    table = soup.find('table')
    
    if table:
        table_body = table.find('tbody')
        
        # Check if tbody is found
        if table_body:
            rows = table_body.find_all('tr')
            for row in rows:
                cols = row.find_all(['td', 'th'])
                cols = [format_data(ele.text.strip()) for ele in cols]
                # Check if there are enough elements to form a key-value pair
                if len(cols) >= 3:
                    category = cols[0]
                    year = cols[1]
                    value = cols[2]
                    # Check if the category is already in data, if not, add it
                    if category not in data:
                        data[category] = {}
                    # Add year and value to the category
                    data[category][year] = value
        else:
            # Handle the case when tbody is not found
            print("Table body not found.")
    else:
        # Handle the case when the table is not found
        print("Table not found.")
    
    return data


def get_specific_data(data, keyword):
    for row in data:
        if any(keyword in cell for cell in row):
            return row
    return ["Data not found"]

def get_change_percentage(data, keyword):
    for row in data:
        if any(keyword in cell for cell in row):
            # Find the percentage value in the row
            match = re.search(r"Değişim %(\d+)", row[0])
            if match:
                return match.group(1)
    return "Data not found"


# Initialize the WebDriver
driver = webdriver.Chrome()  # or use another driver

# Load the tokenizer and model from Hugging Face
tokenizer = AutoTokenizer.from_pretrained("savasy/bert-base-turkish-sentiment-cased")
model = AutoModelForSequenceClassification.from_pretrained("savasy/bert-base-turkish-sentiment-cased")




# Initialize the WebDriver
driver = webdriver.Chrome()  # or use another driver

# Load the tokenizer and model from Hugging Face
tokenizer = AutoTokenizer.from_pretrained("savasy/bert-base-turkish-sentiment-cased")
model = AutoModelForSequenceClassification.from_pretrained("savasy/bert-base-turkish-sentiment-cased")

def analyze_sentiment(text):
    inputs = tokenizer(text, return_tensors="pt", truncation=True, max_length=512)
    outputs = model(**inputs)
    predictions = torch.nn.functional.softmax(outputs.logits, dim=-1)
    return predictions[0][1].item()  # Assuming index 1 is for positive sentiment

# Function to analyze news for a given stock symbol
def analyze_stock_news(stock_symbol):
    # Construct URL based on the stock symbol
    url = f"https://tr.tradingview.com/symbols/BIST-{stock_symbol}/news/"

    # Navigate to the URL
    driver.get(url)

    # Wait for the page to load
    time.sleep(5)

    # List to store news and sentiment scores
    news_sentiment_list = []

    # Find all elements and process only the first 10 news items
    elements = driver.find_elements(By.XPATH, "//*")
    for element in elements:
        style = element.get_attribute('style')
        if style and "order: " in style:
            # Find child elements with the specific class
            child_elements = element.find_elements(By.XPATH, ".//*[contains(@class, 'apply-overflow-tooltip')]")
            for child in child_elements:
                if len(news_sentiment_list) < 2:  # Limit to first 10 news items
                    text = child.text
                    if text:  # Ensure there is text to analyze
                        news_sentiment_list.append(text)

    # Close the WebDriver
    driver.quit()

    result = {}

    if news_sentiment_list:
        for index, text in enumerate(news_sentiment_list, start=1):
            result[f"News {index}"] = text

        average_positive_score = (sum(analyze_sentiment(text) for text in news_sentiment_list) / len(news_sentiment_list)) * 100 + 10
        average_positive_score = min(average_positive_score, 100)
        result["Sentiment Score"] = f"{average_positive_score}"

    else:
        result["No news items found."] = None

    return result



if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
