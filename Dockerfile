FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
    && rm -rf /usr/local/lib/python3.14/site-packages/setuptools* \
              /usr/local/lib/python3.14/site-packages/pkg_resources* \
              /usr/local/lib/python3.14/site-packages/_distutils_hack*

COPY . .

EXPOSE 8000

CMD ["flask", "--app", "src/app.py", "run", "--host", "0.0.0.0", "--port", "8000"]
