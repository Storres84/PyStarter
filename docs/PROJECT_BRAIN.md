# 🧠 PROJECT BRAIN

## Proyecto

PyStarter

## Versión

0.1.0

## Estado

En desarrollo

---

# Objetivo

PyStarter es una herramienta para generar proyectos profesionales de Python de manera automática.

Debe ser capaz de crear:

- Estructura de carpetas
- Archivos base
- Plantillas
- Entorno virtual
- Git
- Configuración inicial
- Dependencias
- Documentación

---

# Filosofía

Automatizar todo lo repetitivo.

El objetivo es que crear un proyecto nuevo tome menos de un minuto.

---

# Tecnologías

- Python
- Git
- Jinja2 (futuro)
- SQLite
- VS Code

---

# Convenciones

- Todo el código en inglés.
- Documentación en español.
- Commits siguiendo Conventional Commits.
- Arquitectura modular.

---

# Proyecto que utilizará PyStarter

TrendHunter AI

---

# Próximo objetivo

Construir installer.py

## Arquitectura actual

PyStarter está desarrollado como un paquete de Python.

Estructura principal:

PyStarter/
│
├── main.py
├── src/
│   └── pystarter/
├── templates/
├── docs/
├── tests/
└── pyproject.toml

El punto de entrada de la aplicación es main.py.

Toda la lógica reside en el paquete pystarter.
