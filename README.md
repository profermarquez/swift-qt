# PerceptronQtSwift

Aplicación de escritorio para Windows desarrollada con **Qt (C++)** e integrada con lógica en **Swift** mediante una **DLL** y un **bridge C ABI**.

El proyecto demuestra una integración funcional y portable entre Qt y Swift en Windows, incluyendo empaquetado y distribución mediante instalador.

---

## 🧱 Arquitectura del proyecto

El setup final del proyecto se basa en tres pilares:

### 1. Qt + Swift + DLL

- Interfaz gráfica desarrollada en **Qt 6 (C++)**
  https://visualstudio.microsoft.com/visual-cpp-build-tools/
  https://my.qt.io/download
  https://doc.qt.io/qt-6/qt-online-installation.html
- Lógica de negocio implementada en **Swift**
- Swift se compila como **DLL** (`Perceptron.dll`)
- La aplicación Qt consume la DLL en tiempo de ejecución

### 2. Bridge C ABI

- Comunicación entre C++ y Swift mediante funciones exportadas con:
  ```swift
  @_cdecl("predict_gate")
  ```

## setup:

- Qt + Swift + DLL
- Bridge C ABI
- NSIS https://nsis.sourceforge.io/Main_Page

## TO DO

- refactorizar Swift como plugin
- pasar a MSI
- mejorar UX
