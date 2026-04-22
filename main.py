import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

db_url='postgresql+psycopg2://postgres:1234@localhost:5432/shopkz_db'

engine = create_engine(db_url)

query = """
SELECT sale_date, total_amount
FROM sales
ORDER BY sale_date ASC;
"""


df = pd.read_sql_query(query, engine)


df['sale_date'] = pd.to_datetime(df['sale_date'])

df.set_index('sale_date', inplace=True)

daily_sales = df['total_amount'].resample('D').sum().fillna(0)

print("--- 1. Дневная выручка(последние 5 лней) ---")
print(daily_sales.tail(5))
print("\n")


comulative_sales = daily_sales.cumsum()

print("--- 2. Накопительная выручка(последние 5 дней) ---")
print(comulative_sales.tail(5))
print("\n")

rolling_avg_7d = daily_sales.rolling(window=7).mean().fillna(0)

print("--- 3. Скользящее среднее за 7 дней(последние 5 дней) ---")
print(rolling_avg_7d.tail(5))
print("\n")


analytics_df = pd.DataFrame({
    'Дневная выручка': daily_sales,
    'Накопительная выручка': comulative_sales,
    'Тренд (7-дней)': rolling_avg_7d
})

analytics_df = analytics_df.round(2)

print("--- ИТОГОВАЯ ТАБЛИЦА ---")
print(analytics_df.tail(10))

# Создаем холст с двумя графиками (2 строки, 1 колонка)
fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(12, 8))

# --- ВЕРХНИЙ ГРАФИК ---
# Столбчатая диаграмма дневной выручки
ax1.bar(daily_sales.index, daily_sales.values, label='Дневная выручка')

# Линия тренда (скользящее среднее)
ax1.plot(rolling_avg_7d.index, rolling_avg_7d.values, label='Тренд (7 дней)')

ax1.set_title('Дневная выручка и тренд')
ax1.set_xlabel('Дата')
ax1.set_ylabel('Выручка')
ax1.legend()
ax1.grid()


# --- НИЖНИЙ ГРАФИК ---
# Линия накопительной выручки
ax2.plot(comulative_sales.index, comulative_sales.values, label='Накопительная выручка')

# Заливка области
ax2.fill_between(comulative_sales.index, comulative_sales.values)

ax2.set_title('Накопительная выручка')
ax2.set_xlabel('Дата')
ax2.set_ylabel('Сумма')
ax2.legend()
ax2.grid()


# Автоматическое выравнивание
plt.tight_layout()

# Показать графики
plt.show()