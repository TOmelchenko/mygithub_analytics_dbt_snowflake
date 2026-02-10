FROM python:3.11-slim

# Install git and dbt-snowflake
RUN apt-get update && \
    apt-get install -y git && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --no-cache-dir dbt-snowflake

# Set working directory
WORKDIR /dbt

# Copy project files
COPY . /dbt

# Set up dbt profiles directory
ENV DBT_PROFILES_DIR=/root/.dbt

CMD ["bash"]