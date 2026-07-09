Feature: Gestion de Encomiendas y Comunicados

#Basado en los criterios de aceptacion (HU-21)
Scenario Outline: Registro fallido de encomienda por información incompleta
Given que el personal del edificio intenta registrar una encomienda
When ingresa el registro con el campo <campo_faltante> vacio
Then el sistema detecta los campos obligatorios vacios
And muestra un mensaje de error
And no guarda el registro hasta completar los datos

Examples:
      | campo_faltante |
      | remitente      |
      | descripcion    |
      | unidad destino |

#Basado en los criterios de aceptacion (HU-23)
Scenario: Confirmacion de recepcion de encomienda desde la app
Given que el residente recibio la notificacion de su encomienda y la recogio
When confirma la recepcion desde la app
Then el sistema registra la fecha y hora de entrega
And actualiza el estado del paquete a "recibido"
And notifica al personal de conserjeria

#Basado en los criterios de aceptacion (HU-24)
Scenario: Publicacion exitosa de un comunicado oficial
Given que el administrador accede al módulo de comunicados
When crea un nuevo aviso con titulo, descripcion y nivel de prioridad y lo publica
Then el aviso queda visible en la app de todos los residentes
And se muestra la fecha y hora de publicacion

