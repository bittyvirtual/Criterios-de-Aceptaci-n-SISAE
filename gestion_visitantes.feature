Feature: Notificacion y Gestion de Visitantes

#Basado en los criterios de aceptacion (HU-12)
Scenario: Notificacion inmediata de llegada de visitante
Given que un visitante llega al edificio
And el personal registra su llegada
When el sistema procesa el registro
Then envia inmediatamente una notificacion push al residente con el nombre del visitante
And muestra botones para autorizar o denegar el ingreso

#Basado en los criterios de aceptacion (HU-12)
Scenario: Falta de respuesta del residente ante una visita
Given que el sistema intenta notificar al residente
And el residente no responde en 30 segundos
When se agota el tiempo de espera
Then el sistema notifica al personal de seguridad para que tome accion
And registra el intento como "sin respuesta"

#Basado en los criterios de aceptacion (HU-13)
Scenario: Alerta por visitante sin permiso previo
Given que un visitante sin permiso previo llega al edificio
When el sistema detecta que no tiene un registro asociado
Then genera una alerta automatica al personal de seguridad
And indica que el visitante no esta registrado y debe ser procesado manualmente

