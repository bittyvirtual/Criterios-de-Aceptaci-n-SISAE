Feature: Gestion de Pagos de Mantenimiento

#Criterio de aceptacion HU-01
Scenario Outline: Visualizacion exitosa del estado de cuenta
Given que el residente accede al módilo de pagos de la app
When consulta su estado de cuenta
Then el sistema muestra el monto pendiente de <monto>
And muestra la fecha de vencimiento <fecha_vencimiento>
And el estado actual se refleja como <estado> de forma clara y actualizada

Examples:
      | monto | fecha_vencimiento | estado    |
      | 350.0 | 10/05/2026        | pendiente |
      | 0.00  | 10/04/2026        | pagado    |
      | 700.0 | 10/03/2026        | moroso    |

#Basado en el flujo de error (HU-01)
Scenario: Fallo de conexion al consultar el estado de cuenta
Given que el residente accede al módulo de pagos
When el sistema no puede recuperar la información por un error de conexión
Then el sistema muestra un mensaje de error indicando que no se pudo obtener la informacion
And sugiere intentarlo nuevamente

#Criterio de aceptacion HU-02
Scenario: Generacion exitosa de boleta o factura digital
Given que el residente confirma el pago del mantenimiento mensual
When el sistema procesa el pago exitosamente
Then genera automaticamente una boleta o factura digital
And la envia al correo del residente
and la deja disponible para descarga en la app

#Basado en el flujo de error (HU-02)
Scenario: Error en la generacion del comprobamte tras pago exitoso
Given que el residente realiza el pago
And ocurre un error en la generacion del comprobante
When el sistema no puede generar la boleta
Then muestra un mensaje de error
And registra el pago igualmente
And notifica al administrador para emitir el comprobante manualmente

