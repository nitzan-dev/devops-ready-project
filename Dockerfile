FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
    && python -m pip install --no-cache-dir --upgrade "setuptools>=78.1.1" \
    && python -m pip uninstall -y setuptools || true

COPY . .

EXPOSE 8000

CMD ["flask", "--app", "src/app.py", "run", "--host", "0.0.0.0", "--port", "8000"]
