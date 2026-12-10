---
title: Verificar Árbol
category: Documentation
star: 9
sticky: 9
article: false
---

# Verificar Árbol

## Descripción

El proceso **Verificar Árbol** revisa que un árbol esté completo y correcto: incorpora los elementos que todavía no forman parte de él y, cuando el árbol corresponde a un **Elemento Contable** (plan de cuentas), además **asigna automáticamente la cuenta padre y ordena las cuentas** según la columna de orden configurada en el árbol.

De esta forma, la jerarquía del plan de cuentas deja de depender de ajustes manuales: el código de cada cuenta determina bajo qué cuenta se ubica y en qué posición se muestra.

## ¿Cuándo se utiliza?

Se utiliza cuando se necesita:

- Reordenar un plan de cuentas cuyas cuentas aparecen desordenadas en el árbol (por ejemplo, la cuenta 80 antes que la 90 y esta antes que la 983).
- Corregir la cuenta padre de las cuentas a partir de su código, sin editar una por una.
- Incorporar al árbol cuentas que existen en el Elemento Contable pero no aparecen en él.
- Revisar un árbol después de una carga masiva de cuentas.

## Acceso

Ventana: **Árbol e Imagen de Nodo** → botón **Verificar Árbol**.

El resultado se visualiza en la ventana **Elemento Contable**.

## Configuración previa del árbol

Para que el proceso asigne la cuenta padre y el orden, el árbol debe tener configuradas dos columnas en la ventana **Árbol e Imagen de Nodo**:

| Campo | Descripción | Obligatorio |
|---|---|---|
| Columna Padre | Columna del registro que guarda la cuenta padre. | Sí, para asignar la cuenta padre |
| Columna de Orden | Columna que determina el orden y la jerarquía (en el plan de cuentas, el código de la cuenta). | Sí, para asignar la cuenta padre y ordenar |

::: warning
La asignación automática de la cuenta padre **solo se realiza si el árbol tiene configurada la Columna de Orden**.
:::

## Parámetros

El proceso no solicita parámetros: se ejecuta sobre el árbol seleccionado.

## Qué realiza el proceso

| Acción | Resultado |
|---|---|
| Asigna la cuenta padre según el código | La cuenta 11 queda bajo la cuenta 1, la 111 bajo la 11, y así sucesivamente en todos los niveles. |
| Ordena las cuentas | Las cuentas quedan en el árbol según el orden de su código. |
| Crea los elementos faltantes | Toda cuenta del Elemento Contable que no esté en el árbol se agrega. |
| Deja en el primer nivel las cuentas sin padre | Si no existe la cuenta que correspondería como padre (por ejemplo, hay una cuenta 70 pero no existe la cuenta 7), la cuenta queda fuera de la jerarquía, en el primer nivel. |

## Flujo del proceso

### 1. Configurar las columnas del árbol

En la ventana **Árbol e Imagen de Nodo**, abrir el árbol del Elemento Contable y completar los campos **Columna Padre** y **Columna de Orden**.

### 2. Ejecutar Verificar Árbol

Pulsar el botón **Verificar Árbol**. El proceso puede demorar unos instantes según la cantidad de cuentas.

### 3. Revisar el resultado en el Elemento Contable

Abrir la ventana **Elemento Contable** y comprobar que las cuentas están ordenadas y que cada una tiene la cuenta padre que corresponde a su código.

### 4. Reiniciar el caché si el árbol no se actualiza

Si el árbol visual no refleja los cambios, reiniciar el caché para que se muestre actualizado.

## Alta y modificación de cuentas

Una vez configurado el árbol, las cuentas nuevas se ubican solas:

- Al **crear** una cuenta, el sistema le asigna la cuenta padre y la ordena según su código.
- Al **modificar el código** de una cuenta, se actualizan su cuenta padre y su posición en el árbol.

## Ejemplo de uso

Un plan de cuentas contiene las cuentas 1, 1.1, 1.1.1 y 1.1.1.001, creadas sin cuenta padre y en desorden.

1. Se configuran la Columna Padre y la Columna de Orden en el árbol del Elemento Contable.
2. Se ejecuta **Verificar Árbol**.
3. El sistema asigna la cuenta 1 como padre de la 1.1, la 1.1 como padre de la 1.1.1 y la 1.1.1 como padre de la 1.1.1.001, y las ordena.
4. Después se crea la cuenta 1.1.2 (cuenta de movimiento): queda ubicada bajo la 1.1, a continuación de la 1.1.1.

## Consideraciones importantes

- La verificación **reasigna todo de forma automática**: los cambios hechos manualmente en la cuenta padre o en el orden **se pierden**.
- La cuenta padre por código **solo funciona en los árboles de Elemento Contable**. En los demás árboles (productos, socios de negocio, etc.) el proceso no asigna cuenta padre a partir de la columna de orden.
- Las cuentas acumulativas (de resumen) **sin cuentas hijas no se muestran** en el árbol, aunque sí tienen asignada su cuenta padre.
- Una cuenta sin la cuenta superior correspondiente (por ejemplo la 70 sin la 7) queda en el primer nivel hasta que se cree su cuenta padre y se vuelva a verificar.
- Si una cuenta no aparece en el árbol del Elemento Contable, ejecutar **Verificar Árbol** para incorporarla.
- Para ver reflejados en pantalla los cambios de padre o de código puede ser necesario reiniciar el caché.

## Ventanas relacionadas

- Árbol e Imagen de Nodo
- Elemento Contable
- [Generar Cargo desde Cuenta Contable](./generate-charge-from-account)
