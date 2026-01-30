SELECT * FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023` LIMIT 10

-- Total de viagens no mês
SELECT COUNT(*) AS total_viagens
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`;

-- Duração média das viagens (em minutos)
SELECT
  AVG(
    TIMESTAMP_DIFF(tpep_dropoff_datetime, tpep_pickup_datetime, MINUTE)
  ) AS duracao_media_min
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`
WHERE tpep_dropoff_datetime IS NOT NULL;

-- Receita total e média por viagem
SELECT
  SUM(total_amount) AS receita_total,
  AVG(total_amount) AS ticket_medio
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`;

-- Viagens por número de passageiros
SELECT
  passenger_count,
  COUNT(*) AS total_viagens
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`
GROUP BY passenger_count
ORDER BY total_viagens DESC;

-- Top 10 locais de pickup
SELECT
  PULocationID,
  COUNT(*) AS total_viagens
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`
GROUP BY PULocationID
ORDER BY total_viagens DESC
LIMIT 10;

-- Viagens por hora do dia
SELECT
  EXTRACT(HOUR FROM tpep_pickup_datetime) AS hora,
  COUNT(*) AS total_viagens
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`
GROUP BY hora
ORDER BY hora;

-- Gorjeta média por método de pagamento
SELECT
  payment_type,
  AVG(tip_amount) AS gorjeta_media
FROM `projetos-de-teste-445920.Taxi_NYC_Trip.Trip_Data_2023`
GROUP BY payment_type
ORDER BY gorjeta_media DESC;
