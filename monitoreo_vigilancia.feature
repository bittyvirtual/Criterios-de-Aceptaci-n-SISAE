Feature: Monitoreo, Vigilancia y Registro de Incidentes

#Basados en los criterios de aceptacion (HU-29)
Scenario: Escabilidad de alerta por evento sospechoso
Given que el sistema genera una alerta por un evento detectado en las camaras
When el personal de seguridad no responde dentro del tiempo establecido
And registra la falta de respuesta del personal

#Basados en los criterios de aceptacion (HU-30)
Scenario: Registro exitoso de un incidente en el edificio
Given que el personal de seguridad accede al modulo de incidentes
When completa el formulario con fecha, hora, tipo y descripcion del incidente y lo guarda
Then el sistema registra el incidente
And lo hace visible para el administrador 
And permite adjuntar evidencias
