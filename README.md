# 🐾 QA Karate API – PetStore Testing

Automatización de pruebas de la **PetStore API** usando **Karate DSL**, con validación de esquemas, reutilización de features y reporting con **Allure**.  
Este proyecto forma parte de mi portafolio como **QA Automation Engineer**.

---

## 🧪 Tech Stack

- 🐍 **Karate DSL** (API Testing + BDD)
- ☕ **Java 17**
- 📦 **Maven**
- 📊 **Allure Report** (para reportes gráficos)
- 🔗 **PetStore Swagger API** – `https://petstore.swagger.io/v2`

---

## 🎯 Objetivo del proyecto

Simular un flujo de pruebas real sobre un API REST público:

- Crear una mascota
- Consultar una mascota por ID
- Buscar mascotas por estado
- Actualizar una mascota existente
- Eliminar una mascota y verificar que ya no existe
- Generar reportes con Allure para visualizar resultados

Todo aplicando buenas prácticas:

- Reutilización de features (`call read`)
- Datos externos en archivos JSON
- Validación de contratos con **schemas** (JavaScript)
- Separación clara por capas (features, data, responses, helpers, runners)

---

## 🗂️ Estructura del proyecto

```bash
qa-karate-api-pets
├── pom.xml
└── src
    └── test
        ├── java
        │   └── runners
        │       ├── CreatePetRunner.java
        │       ├── GetPetRunner.java
        │       ├── SearchPetByStatusRunner.java
        │       ├── UpdatePetRunner.java
        │       ├── DeletePetRunner.java
        │       └── PetsRunner.java       # Ejecuta todos los tests de pets
        └── resources
            ├── karate-config.js          # Configuración global (baseUrl, timeouts, etc.)
            ├── data
            │   └── pets
            │       ├── create_pet.json
            │       ├── find_pet_by_status_params.json
            │       └── update_pet.json   # (opcional / según uso)
            └── features
                ├── common
                │   └── reusable_create_pet.feature
                ├── helpers
                │   └── create_and_return_pet_id.feature
                ├── pets
                │   ├── create_pet.feature
                │   ├── get_pet_by_id.feature
                │   ├── search_pet_by_status.feature
                │   ├── update_pet.feature
                │   └── delete_pet.feature
                └── responses
                    └── pet_success_schema.js

```
---

## 📌 Features implementados
🐶 create_pet.feature:
- Crea una nueva mascota usando datos desde data/pets/create_pet.json.
- Valida la respuesta contra el esquema responses/pet_success_schema.js.
- Extrae el id de la mascota creada.

🔍 get_pet_by_id.feature:
- Usa un helper para crear primero una mascota y obtener su id.
- Hace un GET /pet/{petId}.
- Valida toda la respuesta contra el mismo esquema de éxito.

📊 search_pet_by_status.feature:
- Carga parámetros desde data/pets/find_pet_by_status_params.json (por ejemplo status: "available").
- Llama a GET /pet/findByStatus.
- Verifica que todas las mascotas devueltas tengan el estado esperado.

✏️ update_pet.feature:

- Crea una mascota y obtiene su petId.
- Construye un body dinámico (JSON con id inyectado).
- Hace PUT /pet para actualizarla (nombre, categoría, estado, etc.).
- Valida que la respuesta refleje los nuevos datos.

🗑️ delete_pet.feature:
- Crea una mascota y obtiene el petId.
- Llama a DELETE /pet/{petId} con el header api_key: special-key.

  
---
## ⚙️ Configuración global – karate-config.js

En karate-config.js se define:
- baseUrl = 'https://petstore.swagger.io/v2'
- Timeouts (connectTimeout, readTimeout)
- Logs bonitos en consola (logPrettyRequest, logPrettyResponse)
- Integración con Allure: karate.configure('report', { showLog: true, showAllure: true })
- Manejo de entornos por variable karate.env (por defecto dev) - Esto permite cambiar el entorno fácilmente sin modificar los features.
---
## ▶️ Cómo ejecutar las pruebas

Desde la raíz del proyecto:

Ejecutar todos los tests de mascotas
```bash
mvn test -Dtest=PetsRunner
```
Ejecutar una prueba específica

- Crear mascota
```bash
mvn test -Dtest=CreatePetRunner
```
- Obtener mascota por ID
```bash
mvn test -Dtest=GetPetRunner
```
- Buscar por estado
```bash
mvn test -Dtest=SearchPetByStatusRunner
```
- Actualizar mascota
```bash
mvn test -Dtest=UpdatePetRunner
```
- Eliminar mascota
```bash
mvn test -Dtest=DeletePetRunner
```
---
## 📊 Allure Report

- Después de ejecutar los tests, Karate genera resultados de Allure en:
```bash
target/allure-results
```
- Generar el reporte estático
```bash
allure generate target/allure-results -o target/allure-report --clean
```

- Luego ejecute:
```bash
allure serve target/allure-results
```

- allure serve levanta un servidor local y abre el reporte automáticamente en tu navegador.
---

## 🚀 Mejoras futuras

Añadir pruebas negativas (IDs inválidos, estados no soportados, etc.).

Validación más estricta de esquemas (campos opcionales/obligatorios).

Integración con CI/CD (GitHub Actions, Jenkins o GitLab CI) para:

- Ejecutar tests en cada push.

- Publicar el reporte de Allure como artefacto.
---
## 👩‍💻 Autora

Jaqueline Espino 

(Software Developer en transición a QA Automation Engineer)

💼 Linkedin: https://www.linkedin.com/in/jaquelineespino/

🔗 GitHub: https://github.com/SophxDev
