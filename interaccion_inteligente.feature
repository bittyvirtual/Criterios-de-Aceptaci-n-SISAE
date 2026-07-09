Feature: Interacción Inteligente por Comandos de Voz

#Basado en los criterios de aceptación (HU-33) 
Scenario: Traducción exitosa de un comando de voz a una acción de reserva
Given que el residente activa el asistente de voz integrado 
When emite un comando de voz válido como "reservar el gimnasio mañana a las 7am" 
Then el sistema interpreta correctamente el comando 
And ejecuta la creación de la reserva 
And confirma la ejecución por audio o notificación 
And registra la acción igual que si fuera manual 

#Basado en los criterios de aceptación (HU-33) 
Scenario: Intento de ejecución de comando sin los permisos requeridos
Given que el residente emite un comando de voz para una acción fuera de sus permisos 
When el sistema interpreta el comando y verifica la autorización 
Then el sistema informa al residente que no tiene permisos para esa acción 
And no ejecuta la acción solicitada 

