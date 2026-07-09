Feature: Gestion y Reservas de Areas Comunes

#Basado en los criterios de aceptacion (HU-16)
Scenario: Reserva exitosa de un area comun disponible
Given que el residente selecciona un area disponible y un horario libre
When confirma la reserva
Then el sistema registra la reserva
And envia una confirmacion por notificacion push
And bloquea el horario para otros residentes

#Basado en los criterios de aceptacion (HU-17)
Scenario: Prevencion de reservas simultaneas 
Given que dos residentes intentan reservar el mismo horario simultaneamente 
When el sistrema procesa ambas solicitudes al mismo tiempo
Then confirma solo la primera solicitud que llego
And notifica al segundo residente que el horario ya fue tomado
And le sugiere alternativas de horario

#Basado en los criterios de aceptacion (HU-19)
Scenario: Falla en la activacion de temperatura automatizada
Given que el sistema intenta activar el control de temperatura al iniciar una reserva
When el dispositivo del área falla o no responde
Then notifica al administrador indicando el área y el dispositivo afectado
And la reserva continua activa sin interrupciones

