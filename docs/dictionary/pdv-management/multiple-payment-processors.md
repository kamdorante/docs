---
title: Múltiples Procesadores de Pago en el Punto de Venta
category: Documentation
star: 9
sticky: 9
article: false
---

# Múltiples Procesadores de Pago en el Punto de Venta

## Descripción

Esta funcionalidad permite que una misma caja del Punto de Venta cobre con **distintos procesadores de pago** (por ejemplo, Fiserv y Getnet) y que cada uno se gestione de forma independiente: cada cobro, cada cierre de dispositivo y cada **Lote de Procesador de Pagos** se trabajan por procesador, aunque todos acrediten en la misma cuenta bancaria.

Anteriormente el procesador se configuraba **por cada cuenta de caja**, de modo que una caja solo podía operar con un procesador. Ahora el procesador se define de forma agrupada (por banco) y se asocia directamente a cada **método de pago de tienda**, que representa el dispositivo físico (terminal POS) donde el cliente realiza el pago.

Con esta configuración el sistema:

- Guarda en cada cobro el **procesador de pagos** con el que se realizó.
- Permite **cerrar cada dispositivo** de forma individual desde el cierre de pago en línea.
- Genera un **Lote de Procesador de Pagos** por cada procesador, filtrando únicamente los cobros que le corresponden.

## ¿Cuándo se utiliza?

Se utiliza cuando la organización necesita:

- Cobrar en una misma caja con dispositivos de distintos proveedores (Fiserv, Getnet u otros).
- Asignar a cada terminal física su propio método de pago, para identificar con qué dispositivo se cobró.
- Cerrar la operación de cada dispositivo por separado al finalizar el turno.
- Liquidar por separado los cobros de cada procesador, con sus propias comisiones, retenciones y programa de acreditación.
- Trabajar con varios contratos o condiciones comerciales distintas sobre un mismo banco.

## Acceso

La funcionalidad involucra varias ventanas:

- **Definición de Diario de Caja** — Gestión de Saldos Pendientes → Diario de Caja → Definición de Diario de Caja.
- **Métodos de Pago de Tienda** — Menú de configuración del Punto de Venta → Métodos de Pago de Tienda.
- **Terminal PDV** — Gestión de Ventas → Órdenes de Venta → Punto de Venta → Terminal PDV.
- **Configuración de Lote de Procesador de Pago** — Gestión de Saldos Pendientes → Pagos y Cobros → Configuración de Lote de Procesador de Pago.
- **Lote de Procesador de Pagos** — Gestión de Saldos Pendientes → Pagos y Cobros → Lote de Procesador de Pagos.

## Configuración previa

- La **cuenta de caja** del Punto de Venta debe estar definida en **Definición de Diario de Caja**, con el procesador de pagos configurado a nivel del banco o agrupador, y no repetido en cada cuenta de caja.
- Cada procesador debe tener su socio de negocio, sus cargos y sus tipos de documento (ver [Configuración de Lote de Procesador de Pago](../balance-management/payments-and-receipts/payment-processor-batch-configuration)).
- Cada dispositivo físico debe contar con su **código de terminal** entregado por el proveedor.

## Flujo del proceso

### 1. Definir el procesador de pagos

En **Definición de Diario de Caja**, abrir la cuenta de caja del punto de venta (por ejemplo, *Cajas POS*) y verificar que los procesadores de pago estén configurados a nivel del banco. De esta forma se tiene una sola configuración por procesador y no una por cada cuenta de caja.

### 2. Crear un método de pago de tienda por cada terminal

En la ventana **Métodos de Pago de Tienda**, crear un registro por cada dispositivo físico:

- **Código**: el código de la terminal entregado por el proveedor.
- **Tipo de Pago**: *Débito Directo*.
- **Procesador de Pago**: el procesador al que pertenece el dispositivo (por ejemplo, *Fiserv 1*).
- **Nombre**: un nombre que identifique el dispositivo y la sucursal (por ejemplo, *Fiserv Sucursal Centro POS*). Se recomienda usar el mismo nombre acordado con el proveedor al homologar la terminal.
- **Activo**: *Sí*.

Ver [Métodos de Pago de Tienda](./store-payment-method).

### 3. Asignar el método de pago a cada caja

En la ventana **Terminal PDV**, abrir la caja donde estará el dispositivo y, en la pestaña **Asignación de Formas de Pago**, crear una asignación que apunte al método de pago de tienda de esa terminal física. Completar:

- **Terminal PDV**: la caja que usará el dispositivo.
- **Método de Pago de Tienda**: el creado en el paso anterior.
- **Nombre**: nombre con el que se mostrará en el POS.
- **Tipo Documento Destino**: *Cobro (En Línea)*.
- **Tipo de Documento para Reembolso**: *Pago (OnLine)*.
- **Acceso en Línea**, **Permitir para Reembolso** y demás opciones según el uso del dispositivo.

Se crea **una asignación por cada terminal** que tenga la caja. Una misma caja puede tener activas varias asignaciones al mismo tiempo (por ejemplo, un dispositivo Fiserv y uno Getnet).

### 4. Cobrar en el Punto de Venta

Al cobrar una orden, en el campo **Métodos de Pago** se elige el método de pago correspondiente al dispositivo con el que el cliente va a pagar (por ejemplo, *Fiserv Sucursal Centro POS*). El sistema envía la operación al dispositivo y muestra el mensaje de procesamiento; el cliente debe **aceptar la transacción en el dispositivo**.

Al confirmarse el pago, el cobro queda registrado con el **procesador de pagos** utilizado. En una misma orden se pueden registrar varios cobros con métodos y procesadores distintos.

### 5. Cerrar cada dispositivo

En el **Cierre de Pago en Línea** del Punto de Venta, el sistema muestra la lista de **Procesadores de Pagos a cerrar**. Cada dispositivo se cierra de forma individual. Si no hay cobros pendientes en ningún procesador, el sistema lo informa y se puede continuar con el cierre de caja normal.

### 6. Cerrar la caja

Una vez cerrados los dispositivos, se realiza el **Cierre de Caja** habitual. Si quedan cierres de dispositivos abiertos, el sistema no permite cerrar la caja y se deben completar primero desde el cierre de pago en línea.

### 7. Generar el Lote de Procesador de Pagos

En **Configuración de Lote de Procesador de Pago** se asigna a cada configuración su **Procesador de Pago**. Al crear un lote, el sistema toma automáticamente el procesador de la configuración y, al crear las líneas, **filtra solo los cobros de ese procesador**. Así se obtiene un lote por cada procesador, con su propia tarifa, retención y programa de acreditación.

## Ejemplo de uso

Una sucursal tiene una caja con dos dispositivos: uno Fiserv y uno Getnet, ambos acreditando en la misma cuenta bancaria.

1. En **Definición de Diario de Caja** se verifica que ambos procesadores estén definidos a nivel del banco.
2. En **Métodos de Pago de Tienda** se crean *Fiserv Sucursal POS* (procesador *Fiserv 1*) y *Getnet Sucursal POS* (procesador *Getnet*), cada uno con el código de su terminal.
3. En **Terminal PDV** → **Asignación de Formas de Pago** de la caja, se agregan las dos asignaciones.
4. Durante el día, una venta se cobra con *Fiserv Sucursal POS* y otra con *Getnet Sucursal POS*. Cada cobro guarda su procesador.
5. Al finalizar el turno, en **Cierre de Pago en Línea** se cierra primero el dispositivo Fiserv y luego el Getnet, y después se hace el **Cierre de Caja**.
6. En **Lote de Procesador de Pagos** se crea un lote para Fiserv y otro para Getnet; cada uno incluye únicamente los cobros de su procesador.

## Consideraciones importantes

- El procesador se define **por banco o agrupador**, no por cada cuenta de caja. Esto evita repetir la configuración en cada cuenta.
- Se requiere **un método de pago de tienda por cada terminal física** y **una asignación de forma de pago por cada caja** que utilice esa terminal.
- Cada cobro conserva el **procesador de pagos** con el que se realizó; este dato es el que permite separar los lotes por procesador.
- Si dos contratos con un mismo procesador tienen condiciones distintas (comisiones, retenciones, plazos), se deben crear **procesadores distintos** y **configuraciones de lote distintas**.
- Al crear líneas de un lote, el sistema solo incluye cobros cuyo procesador coincide con el del lote. También valida que el método de pago y la cuenta bancaria correspondan al mismo procesador.
- Los procesadores sin configuración específica pueden quedar sin procesador de pago en su configuración de lote.
- No es posible cerrar la caja mientras existan **cierres de dispositivo abiertos**. Se resuelven desde el cierre de pago en línea.
- Se recomienda validar, para cada procesador, los casos de uso habituales: varios cobros en una misma orden, anulaciones, devoluciones y cancelación de verificación, comprobando que el dispositivo refleje la operación como anulada.
- Los códigos de terminal son datos del comercio: se cargan solo en la configuración y no deben compartirse fuera de la organización.

## Ventanas relacionadas

- [Métodos de Pago de Tienda](./store-payment-method)
- [Agregar un Usuario a Punto de Venta](./add-user-to-pos)
- [Retiro y Depósito Automáticos al Cerrar Caja POS](../balance-management/bank-operations/auto-deposit-on-pos-cash-close)
- [Configuración de Lote de Procesador de Pago](../balance-management/payments-and-receipts/payment-processor-batch-configuration)
- [Lote de Procesador de Pagos](../balance-management/payments-and-receipts/payment-processor-batch)
- [Cierre de Lote de Procesador de Pagos](../balance-management/payments-and-receipts/processor-batch-closing)
