# 🍔 KubeFoods - CI/CD Pipeline & Self-Healing

Este repositorio contiene la solución técnica para el reto DevOps de **KubeFoods**. El proyecto implementa un pipeline de Integración y Entrega Continua (CI/CD) capaz de detectar fallos en producción y auto-recuperarse (Rollback) sin intervención humana.

## 📋 Objetivos Cumplidos
- [x] **Contenedorización:** Dockerización de una aplicación web Nginx.
- [x] **Orquestación:** Despliegue en cluster Kubernetes (Minikube).
- [x] **Automatización:** Pipeline CI/CD con GitHub Actions.
- [x] **Resiliencia:** Implementación de Rollback automático ante fallos de validación.

## 🛠️ Arquitectura y Tecnologías
* **GitHub Actions:** Motor de automatización para Build, Deploy y Validate.
* **Docker:** Creación de imágenes inmutables.
* **Kubernetes (Minikube):** Plataforma de orquestación.
    * Deployment: Gestiona las réplicas y el historial de versiones.
    * Service: Expone la aplicación vía NodePort.
    * Probes: Liveness y Readiness probes configurados.

## 🔄 Flujo del Pipeline (CI/CD)
El archivo workflow .github/workflows/ci-cd.yaml define los siguientes pasos:

1.  **Build:** Construye la imagen Docker etiquetada con el SHA del commit.
2.  **Deploy:** Actualiza los manifiestos y aplica la configuración en el cluster.
3.  **Validate (Health Check):**
    * El pipeline espera a que los pods inicien.
    * Ejecuta una petición curl al endpoint /health.
4.  **Rollback Automático:**
    * Si el endpoint /health devuelve un error (ej. 500), el pipeline ejecuta kubectl rollout undo.
    * El sistema regresa a la última versión estable conocida.

## 🧪 Validación y Pruebas (Evidencia)

### 1. Despliegue Exitoso (v1.0)
Se desplegó la versión estable (Fondo Azul).
* **Resultado:** El health check respondió 200 OK.
* **Estado:** El pipeline finalizó exitosamente.

### 2. Simulación de Fallo (v2.0 - Broken)
Para demostrar la capacidad de "Self-Healing", se introdujo un error intencional:
* **Cambio Visual:** Fondo Rojo y mensaje de error.
* **Cambio Técnico:** El archivo Dockerfile fue modificado para devolver **Error 500** en la ruta /health.
* **Reacción del Sistema:**
    * GitHub Actions detectó el fallo durante la fase de validación.
    * Se ejecutó el comando de reversión automáticamente.
    * La aplicación volvió a la versión v1.0 (Azul) en segundos.

## 🧠 Reflexión
Este proyecto demuestra que la automatización no termina en el despliegue ("Fire and Forget"). Es crítico implementar mecanismos de validación post-despliegue. La capacidad de realizar un Rollback automatizado asegura la alta disponibilidad del servicio y protege la experiencia del usuario final ante errores humanos o de código.

---
**Autores:** David González y Alfonso Lirola

