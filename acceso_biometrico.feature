Feature: Control Automatizado de Acceso Biometrico

Scenario Outline: Acceso exitoso mediante reconocimiento facial
Given que el residente se encuentra mediante reconocimiento facial
And tiene su rostro registrado en el sistema
When el sensor activa camara y captura el rostro
Then el sistema valida la identidad en <tiempo_validacion> segundos con precision mayor a <precision>
And la puerta se abre automaticamente 
And el evento queda registrado en el historial

Examples:
      | tiempo_validacion | precision |
      | 1.0               | 98%       |
      | 1.4               | 99%       |

#Basado en los criterios de aceptacion (HU-06)
Scenario: Intento de acceso a un área no autorizada
Given que el residente intenta acceder a un area no autorizada
When el sistema verifica sus permisos
Then la puerta permanece cerrada
And el sistema muestra un mensaje de acceso denegado
And registra el intento de acceso 

#Basado en los criterios de aceptacion (HU-07)
Scenario: Bloqueo de acceso tras multiples intentos fallidos
Given que el sistema no puede reconocer el rostro del residente
When se superan los 3 intentos permitidos
Then deniega el acceso
And muestra un mensaje de error
And genera una alerta automatica al personal de seguridad

