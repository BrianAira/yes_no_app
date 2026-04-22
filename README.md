# Yes No App - Flutter 🚀

Una aplicación móvil interactiva desarrollada en Flutter que utiliza inteligencia artificial (vía API externa) para responder a preguntas cerradas. Este proyecto fue diseñado poniendo especial énfasis en la **Arquitectura Limpia (Clean Architecture)** y la gestión de estado reactiva.

## 📸 Demo
*(Opcional: Aquí puedes insertar un GIF de la app funcionando en tu teléfono)*
![Demo de la App](https://via.placeholder.com/300x600?text=Insertar+GIF+Aqui)

## ✨ Características
- **Respuestas Inteligentes:** Consumo de la API [YesNo.wtf](https://yesno.wtf/) para obtener respuestas visuales (GIFs) y textuales.
- **Gestión de Estado:** Implementación de **Provider** para un flujo de datos eficiente y desacoplado.
- **Auto-Scroll:** Experiencia de usuario optimizada con desplazamiento automático al recibir nuevos mensajes.
- **Tema Dinámico:** Soporte para **Material 3** con paletas de colores personalizables.
- **Diseño Responsivo:** Interfaz adaptada mediante el uso de `SafeArea`, `Expanded` y `Column` layouts.

## 🏗️ Arquitectura
El proyecto sigue los principios de separación de capas para facilitar el mantenimiento y las pruebas:

- **Domain (Entidades):** Define los objetos de negocio puros (`Message`, `FromWho`).
- **Infrastructure (Modelos y Data Sources):** Manejo de datos externos, mapeo de JSON (Mappers) y peticiones HTTP con **Dio**.
- **Presentation (Providers y Widgets):** Lógica de interfaz de usuario y componentes visuales reutilizables.

## 🛠️ Tecnologías Utilizadas
- [Flutter](https://flutter.dev/) - Framework UI.
- [Dart](https://dart.dev/) - Lenguaje de programación.
- [Provider](https://pub.dev/packages/provider) - State Management.
- [Dio](https://pub.dev/packages/dio) - Cliente HTTP.
- [Material 3](https://m3.material.io/) - Sistema de diseño.

## 🚀 Instalación y Configuración

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/BrianAira/bg-remove-app.git](https://github.com/BrianAira/yes_no_app.git)