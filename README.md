# Zulu Gradle Docker Image

Imagen Docker ligera basada en [`alejandroa714/zulu-jvm`](https://hub.docker.com/repository/docker/alejandroa714/zulu-jvm/tags), que incluye:

- **Zulu JDK 21 (headless)**  
- **Gradle 9.0.0** ya instalado y listo para usar.  
- Verificación de integridad mediante `sha256sum`.

---

## 📦 Etiquetas disponibles

| Tag | Descripción |
|------|-------------|
| `9.0.0` | Gradle 9.0.0 con Zulu JDK 21.0.8 (headless) |
| `latest` | Alias de la versión estable más reciente |

---

## 🚀 Uso rápido

### Descargar la imagen
```bash
docker pull alejandroa714/zulu-gradle:9.0.0
