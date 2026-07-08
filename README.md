# Desarrollo e Implementación de un Sistema Multiplataforma de Ventas e Inventario para la Ferretería Jesús utilizando Flutter y SCRUM

## Curso
METODOLOGÍA ÁGILES

## Estudiantes
- CAMPOS MORA, SEBASTIAN DAVID
- LOYOLA MENDOZA, ANDREA NICOLE
- MATEO CHUQUISPUMA, VICTOR TORIBIO
- ROJAS AGAPITO, PEDRO JARAMILLO 
- ROJAS CAYCHO, NIKOLL GISEL

## Organización de Ramas

| Integrante | Rama Asignada | Responsabilidad |
|---|---|---|
| Mateo Chuquispuma / Victor Toribio | feature/login-auth | Login, autenticación y roles |
| Sebastian David Campos Mora | feature/products-inventory | Productos e inventario |
| Andrea Nicole Loyola Mendoza | feature/ui-responsive | Diseño UI/UX responsive |
| Pedro Agapito | feature/sales-payment | Ventas y métodos de pago |
| Nikoll Gisel Rojas Caycho | feature/reports-dashboard | Reportes y dashboard |

### Flujo de trabajo Git
feature/* → develop → main

---

# 📑 Informe de Entrega Técnica - Sprint 1

**Desarrollador Responsable:** Campos Mora, Sebastian  
**Rol:** Backend & Base de Datos  
**Fecha:** 07 de Julio, 2024

## 1. Implementación: Pantalla de Asignación de Sprint
Se ha incorporado una nueva interfaz de entrada (`Splash Screen`) denominada **`SprintAssignmentScreen`**, diseñada para cumplir con los estándares de identificación de proyectos bajo metodologías ágiles.

### **¿Qué se agregó?**
*   **Interfaz de Presentación:** Una pantalla con estética "Dark Mode" que centraliza los datos del curso, el proyecto y el responsable del Sprint actual.
*   **Lógica de Transición:** Un flujo de navegación automatizado que redirige al usuario hacia el módulo de autenticación (`LoginScreen`) tras un intervalo de 4 segundos.

### **¿Cómo se realizó?**
*   **UI Dinámica:** Implementación mediante widgets de composición (`Column`, `Padding`, `Text`) con estilos personalizados que respetan la jerarquía visual solicitada (colores azul acentuado y gris para metadatos).
*   **Gestión de Ciclo de Vida:** Uso de `initState` y `Future.delayed` para una transición fluida y eficiente, asegurando la limpieza de recursos al cambiar de pantalla.

## 2. Optimización y Corrección de Sistema (Bug Fix)
Se detectó y solucionó un error crítico que provocaba una pantalla en blanco persistente al ejecutar la aplicación en entornos Web (Google Chrome).

### **¿Qué se corrigió?**
*   **Conflicto de Inicialización de SQLite:** El sistema intentaba cargar drivers de `sqflite_ffi` incompatibles con el navegador, interrumpiendo el hilo principal de ejecución.

### **¿Cómo se realizó?**
*   **Detección de Plataforma Nativa:** Se modificó `main.dart` para incluir validaciones mediante `kIsWeb` y `Platform.is...`. Ahora el motor de base de datos solo se inicializa en entornos de escritorio (Windows/Linux), permitiendo que la versión Web funcione para pruebas de interfaz sin crashear.

## 3. Justificación Técnica
1.  **Trazabilidad Agil:** Bajo SCRUM, es vital que cada incremento sea claramente atribuible a su responsable y fase. Esta pantalla formaliza la entrega del Sprint 1.
2.  **Robustez Multiplataforma:** La corrección técnica asegura la "portabilidad" del código, permitiendo que el equipo de diseño UI trabaje en Web mientras el equipo de Backend desarrolla en Desktop.
3.  **Profesionalismo:** Mejora la primera impresión del sistema, dotándolo de una identidad académica y corporativa desde el arranque.

---

## ✅ Estado Final de la Entrega
- [x] **Pantalla Splash:** Implementada y validada visualmente contra mockup.
- [x] **Redirección:** Automatizada (4s) hacia el módulo de autenticación.
- [x] **Compatibilidad Web:** Error de pantalla en blanco corregido mediante `Conditional Initialization`.
- [x] **Base de Datos:** Estructura de tablas y datos semilla verificados.
- [x] **Documentación:** Informe técnico integrado en el repositorio.
