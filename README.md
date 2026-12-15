# TP 29 : RabbitMQ (Management) avec Docker + Exchange/Queue/Binding + Publish/Consume

> **Cours :** Architecture Microservices : Conception, Déploiement et Orchestration  
> **Auteur :** Moad Moussaoui

---

## 🎯 Objectifs du TP

1. Déployer **RabbitMQ 3.12.9-management** avec Docker (`docker pull`, `docker run` / `docker compose up -d`).
2. Accéder à l'interface Web d'administration (`http://localhost:15672`, identifiants `guest` / `guest`).
3. Créer un **Exchange** (`2iteExchange`, type `direct`, `durable: true`) et une **Queue** (`2iteQueue`, type `classic`, `durable: true`).
4. Configurer un **Binding** entre `2iteExchange` et `2iteQueue`.
5. Publier un message dans l'exchange (`Publish message`) et le lire depuis la queue (`Get messages` avec `Nack message requeue true` ou `Ack message`).

---

## 🐳 Lancement avec Docker

### Option 1 : Commande `docker run` (directe du TP)
```bash
docker pull rabbitmq:3.12.9-management
docker run -d --hostname rabbit --name rabbit-server -p 15672:15672 -p 5672:5672 rabbitmq:3.12.9-management
```

### Option 2 : Via `docker-compose.yml`
```bash
docker compose up -d
```

- **Interface Web Management :** [http://localhost:15672](http://localhost:15672) (`guest` / `guest`)
- **Port Broker AMQP :** `5672`

---

## 📸 Étapes & Captures

### 1. Page d'accueil Overview (`http://localhost:15672`)
![RabbitMQ Overview](docs/images/01-rabbitmq-overview.jpg)

### 2. Exchange `2iteExchange` (`direct`, `durable: true`) et Binding
![Exchange 2iteExchange](docs/images/02-rabbitmq-exchange-2iteExchange.png)

### 3. Lecture des messages (`Get Message(s)` avec `Nack message requeue true`)
![Queue Get Messages](docs/images/03-rabbitmq-queue-2iteQueue.png)

---

## ⚡ Automatisation via API Management (Optionnel)

Le script [`scripts/setup-rabbitmq.ps1`](scripts/setup-rabbitmq.ps1) permet d'automatiser la création de `2iteExchange`, `2iteQueue`, le binding, la publication et la lecture via l'API HTTP de RabbitMQ (`http://localhost:15672/api`), et [`definitions.json`](definitions.json) contient la topologie exportée.
