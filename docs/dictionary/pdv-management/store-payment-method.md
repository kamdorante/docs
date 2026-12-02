---
title: Métodos de Pago de Tienda
category: Documentation
star: 9
sticky: 9
article: false
---

# Métodos de Pago de Tienda

## Descripción

La ventana **Métodos de Pago de Tienda** define los métodos de pago que se pueden usar en las tiendas y puntos de venta. Cada registro representa un medio de cobro concreto: un tipo de vale, una cuenta o, en el caso de los pagos con tarjeta, **un dispositivo físico (terminal POS)** con su código y el procesador de pagos al que pertenece.

Se crea **un método de pago por cada terminal** y luego se asigna a las cajas del Punto de Venta desde la pestaña *Asignación de Formas de Pago* de la **Terminal PDV**.

## ¿Cuándo se utiliza?

Se utiliza cuando la organización necesita:

- Dar de alta un nuevo dispositivo de cobro con tarjeta en una sucursal.
- Identificar con qué terminal y procesador se realizó cada cobro.
- Definir métodos de pago complementarios, como vales o devoluciones.
- Activar o desactivar un método de pago sin eliminarlo.

## Acceso

Menú: **Configuración del Punto de Venta → Métodos de Pago de Tienda**

## Pestañas

### Método de Pago

Pestaña única con los datos del método de pago. La información relevante incluye:

- **Compañía** y **Organización**
  Entidad a la que pertenece el método de pago. Con organización *\** el método está disponible para todas.

- **Código**
  En los métodos que representan un dispositivo, es el código de la terminal entregado por el proveedor.

- **Tipo de Pago**
  Clasificación del método (por ejemplo, *Débito Directo*, *Cheque*, *Cuenta*).

- **Procesador de Pago**
  Procesador al que pertenece el dispositivo (por ejemplo, *Fiserv 1*). Es el dato que se copia al cobro y permite separar los lotes por procesador.

- **Nombre**
  Nombre con el que se identifica el método. Para terminales conviene que indique proveedor y sucursal.

- **Activo**
  Habilita o deshabilita el método sin eliminarlo.

- **Descripción**, **Tipo de Retención** y **No Aplica Retención**
  Datos complementarios según el uso.

## Flujo del proceso

### 1. Crear el método de pago

Pulsar **Nuevo** y completar compañía, organización, código, tipo de pago, procesador de pago y nombre.

### 2. Guardar y activar

Verificar que **Activo** esté marcado y guardar.

### 3. Asignarlo a la caja

En **Terminal PDV** → pestaña **Asignación de Formas de Pago**, crear la asignación que apunte a este método. Ver [Múltiples Procesadores de Pago en el Punto de Venta](./multiple-payment-processors).

## Ejemplo de uso

Dar de alta una nueva terminal Fiserv en una sucursal:

1. Abrir **Métodos de Pago de Tienda** y pulsar **Nuevo**.
2. Código = código de la terminal; Tipo de Pago = *Débito Directo*; Procesador de Pago = *Fiserv 1*; Nombre = *Fiserv Sucursal Centro POS*.
3. Marcar **Activo** y guardar.
4. En **Terminal PDV**, abrir la caja de la sucursal, ir a **Asignación de Formas de Pago** y crear la asignación hacia *Fiserv Sucursal Centro POS*.
5. En el POS, al cobrar, el método aparece en la lista de **Métodos de Pago**.

## Consideraciones importantes

- Se debe crear **un método de pago por cada terminal física**, aunque varias terminales pertenezcan al mismo procesador.
- El **Procesador de Pago** debe coincidir con el configurado en el banco y en la **Configuración de Lote de Procesador de Pago**; de lo contrario los cobros no entrarán en el lote esperado.
- Los métodos sin procesador (por ejemplo, vales o cheques) no participan en los lotes de procesador.
- Desactivar un método impide usarlo en nuevos cobros, pero no afecta los cobros ya registrados.
- El **código de terminal** es información del comercio; no debe compartirse fuera de la organización.

## Ventanas relacionadas

- [Múltiples Procesadores de Pago en el Punto de Venta](./multiple-payment-processors)
- [Configuración de Lote de Procesador de Pago](../balance-management/payments-and-receipts/payment-processor-batch-configuration)
- [Lote de Procesador de Pagos](../balance-management/payments-and-receipts/payment-processor-batch)
