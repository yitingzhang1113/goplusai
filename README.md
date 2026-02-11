# GoPlusAI

GoPlusAI is a production-oriented AI application service platform built with Go, designed to showcase how real-world AI systems are architected, implemented, and deployed in a scalable and maintainable way.

The project emphasizes backend engineering practices, including AI service integration, asynchronous processing, streaming responses, and cloud-ready system design. It serves as a practical reference for building production-grade AI-powered applications, rather than a demo-level prototype.

## 📌 Index
- Tech Stack
- System Architecture
- Features
- Installation
- Contribution

## Tech Stack
- Backend: Go, Gin, GORM
- AI / ML: LLM APIs, ONNX Runtime (MobileNetV2)
- Database: MySQL
- Cache: Redis
- Message Queue: RabbitMQ
- Frontend: Vue 3
- Infrastructure: Docker, AWS

## 🏗️ System Architecture

GoPlusAI adopts a layered and modular architecture to ensure scalability, maintainability, and high concurrency.
Each component is decoupled to allow independent development, deployment, and future extension.

### Architecture Layers

![System architecture diagram](image.png)

#### Frontend Layer
- Built with Vue 3
- Provides user interfaces for:
	- Authentication and authorization
	- Multi-session AI chat
	- Image upload and recognition
- Receives real-time AI responses via Server-Sent Events (SSE) for low-latency interaction

#### Backend Service Layer
- Implemented using Go + Gin
- Responsible for:
	- API routing and request validation
	- Business logic orchestration
	- User and session management
- Serves as the central coordinator between frontend clients, AI inference services, and infrastructure components

#### AI Inference Layer
- Supports multiple AI capabilities:
	- LLM-based conversational AI with streaming output
	- Image recognition using ONNX Runtime (MobileNetV2)
- Uses a factory-based provider pattern to decouple AI models from business logic, enabling extensibility and clean abstraction when adding new models or providers

#### Asynchronous Processing Layer
- RabbitMQ is used for message queuing and background task processing
- Chat message persistence and AI-related tasks are handled asynchronously
- Prevents blocking request threads and improves throughput under concurrent workloads

#### Data & Cache Layer
- MySQL for persistent storage:
	- Users
	- Conversation sessions
	- Message history
- Redis for:
	- Caching frequently accessed data
	- Session-related and performance-critical data

#### Infrastructure Layer
- Services are containerized using Docker
- Deployed on AWS
- Designed to be cloud-ready and suitable for production environments

## Request Flow
- Client sends a request from the frontend
- Backend service validates and processes the request
- Tasks are optionally published to RabbitMQ for asynchronous handling
- AI inference services generate results (streamed when applicable)
- Data is persisted or cached
- Responses are streamed back to the client in real time

## Features
### 1. 🤖 Multi-Session AI Chat
- Persistent, multi-turn conversations with context memory
- Conversation history stored in MySQL
- Streaming responses via SSE for improved user experience

### 2. 🖼️ Image Recognition Service
- End-to-end inference pipeline:
	- Image upload
	- Data preprocessing
	- ONNX model inference (MobileNetV2)
	- Classification result output
- Designed to reflect real-world AI vision service workflows

### 3. ⚡ Asynchronous & High-Concurrency Design
- RabbitMQ-based background task processing
- Non-blocking AI calls and message persistence
- Architecture optimized for scalability and concurrent access

### 4. 🧩 Extensible AI Model Architecture
- Factory-based provider design
- Easy integration of new AI models or inference backends
- Clear separation of concerns between business logic and AI services

### 5. 🌐 Full-Stack Implementation
- Go-based backend services
- Vue 3 frontend for user interaction
- A complete, runnable AI application service platform

## Installation
⚠️ Installation instructions will be provided in future updates.

The project is designed to be deployed using Docker and cloud infrastructure on AWS.
