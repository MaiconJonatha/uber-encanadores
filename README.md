# 🔧 Uber para Encanadores

Uma plataforma moderna de agendamento de serviços de encanamento para a Inglaterra.

## 📋 Funcionalidades

- ✅ Registro e autenticação de encanadores
- ✅ Sistema de agendamento de serviços
- ✅ Localização geográfica (GPS)
- ✅ Avaliações e comentários
- ✅ Pagamento via Stripe
- ✅ Histórico de serviços

## 🏗️ Arquitetura

```
app/
├── models/          # Modelos Rails (Plumber, Client, Service, etc)
├── controllers/     # Controladores
├── views/           # Views
└── services/        # Business logic

lib/
├── schedulers/      # Tarefas agendadas
└── utils/           # Utilitários

spec/                # Testes RSpec
```

## 🚀 Início Rápido

```bash
bundle install
rails db:create
rails db:migrate
rails s
```

## 📅 Tarefas Automáticas

Este projeto roda análise de código **todos os dias** via Claude Code.

---
**Criado**: 2026-04-23
**Região**: Inglaterra 🇬🇧
