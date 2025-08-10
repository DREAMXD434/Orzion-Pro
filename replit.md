# Orzion Pro - OrzattyStudios

## Overview

Orzion Pro es una aplicación web de chatbot IA avanzada desarrollada con FastAPI que actúa como proxy a la API de OpenRouter. La aplicación proporciona una experiencia de chat completamente renovada con características profesionales como autenticación de usuarios, historial de chats, escritura progresiva, soporte markdown avanzado, herramientas Pro integradas y efectos visuales inmersivos. El sistema presenta al modelo DeepSeek V3 como "Orzion Pro", la versión mejorada de OrzattyGPT, desarrollada exclusivamente por Dylan Orzatty - OrzattyStudios.

## User Preferences

Estilo de comunicación preferido: Lenguaje simple y cotidiano.
Idioma: Español
Marca: OrzattyStudios / Dylan Orzatty

## System Architecture

### Backend Architecture
- **Framework**: FastAPI con Python para el servidor web
- **Patrón Proxy API**: Actúa como intermediario entre el frontend y la API de OpenRouter
- **Streaming Support**: Implementa streaming de respuestas con escritura progresiva de 1ms por carácter
- **Sistema de Autenticación**: Registro y login de usuarios con almacenamiento en memoria (LocalStorage + servidor)
- **Gestión de Historial**: Sistema completo de guardado y recuperación de conversaciones
- **Dataset de Conocimiento**: Sistema avanzado que inyecta contexto de Orzion Pro para que el bot se identifique correctamente
- **Servicio de Archivos Estáticos**: Sirve archivos HTML, CSS y JavaScript directamente
- **Configuración CORS**: Configurado para solicitudes de origen cruzado
- **Configuración Basada en Entorno**: Usa variables de entorno para manejo de claves API

### Frontend Architecture
- **Technology Stack**: Vanilla HTML5, CSS3, JavaScript con librerías CDN (Highlight.js, Marked.js, Font Awesome)
- **Responsive Design**: Diseño completamente responsivo optimizado para móviles y escritorio
- **Sistema de Autenticación UI**: Pantalla de login/registro con transiciones animadas
- **Pantalla de Bienvenida**: Efectos visuales con "Bienvenidos a Orzion Pro" y animaciones de lucesitas
- **Chat Interface Avanzada**: 
  - Escritura progresiva carácter por carácter
  - Soporte markdown completo con resaltado de sintaxis
  - Bloques de código con botones de copiar y etiquetas de lenguaje
  - Sidebar con historial de chats y herramientas Pro
- **Herramientas Pro**: Generador de código, traductor, resumen de texto, análisis de datos
- **Mobile Optimization**: Sidebar responsivo con toggle para móviles

### API Design
- **RESTful Endpoints**: 
  - `/api/register` - Registro de usuarios
  - `/api/login` - Autenticación de usuarios
  - `/api/chat` - Chat con streaming support
  - `/api/chat-history/{username}` - Recuperación de historial
  - `/api/save-chat` - Guardado de conversaciones
- **Request/Response Models**: Pydantic models extendidos para usuarios, chats e historial
- **Streaming Response**: Implementación de Server-Sent Events para escritura progresiva
- **Error Handling**: Mensajes de error estructurados y user-friendly

### Security Considerations
- **API Key Protection**: OpenRouter API key almacenada como variable de entorno
- **User Session Management**: Gestión de sesiones con localStorage y validación en servidor
- **Input Validation**: Validación extendida con Pydantic para todos los endpoints
- **CORS Policy**: Configurado para desarrollo

### Advanced Features
- **Progressive Typing**: Escritura carácter por carácter con delay de 1ms
- **Markdown Support**: Renderizado completo de markdown con highlight.js
- **Code Blocks**: Bloques de código con syntax highlighting y botones de copiar
- **Welcome Effects**: Animaciones de bienvenida con efectos de lucesitas
- **Chat History**: Sistema completo de persistencia de conversaciones
- **Pro Tools**: Herramientas integradas para código, traducción, resumen y análisis
- **Responsive Design**: Optimización completa para móviles y tablets
- **Brand Identity**: Sistema de conocimiento que asegura que el bot se identifique como Orzion Pro by OrzattyStudios

### Data Flow
1. Usuario se autentica o registra en la pantalla de login
2. Se muestra animación de bienvenida con efectos visuales
3. Usuario envía mensaje a través de la interfaz de chat
4. JavaScript envía POST request a `/api/chat` con streaming habilitado
5. Backend inyecta contexto de Orzion Pro y envía request a OpenRouter API
6. Respuesta se transmite via streaming con escritura progresiva
7. Frontend renderiza markdown y código con syntax highlighting
8. Chat se guarda automáticamente en el historial del usuario

## External Dependencies

### Third-party APIs
- **OpenRouter API**: Primary AI model provider para acceso a DeepSeek V3
  - Requiere autenticación con OPENROUTER_API_KEY
  - Presenta DeepSeek V3 como "Orzion Pro" en la interfaz
  - Soporte para streaming responses
  - Configurado con contexto de conocimiento personalizado

### Python Dependencies
- **FastAPI**: Web framework para APIs con soporte para streaming
- **HTTPX**: HTTP client para requests asíncronos a OpenRouter
- **Uvicorn**: ASGI server con hot reload para desarrollo
- **Pydantic**: Validación de datos y serialización extendida

### Frontend Dependencies
- **Font Awesome**: Librería de iconos (CDN) para UI profesional
- **Highlight.js**: Syntax highlighting para bloques de código
- **Marked.js**: Parser de Markdown para renderizado avanzado
- **Modern Browser APIs**: Fetch, localStorage, clipboard API

### Infrastructure Requirements
- **Environment Variables**: 
  - `OPENROUTER_API_KEY` - Requerida para acceso a la API
- **Static File Directory**: `/static` para assets del frontend
- **Port Configuration**: Puerto 5000 para desarrollo y deployment
- **Memory Storage**: Sistema de usuarios y chats en memoria (desarrollo)
- **Browser Storage**: localStorage para persistencia de sesiones