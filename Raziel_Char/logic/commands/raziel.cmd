; The CMD file.
;
; Two parts: 1. Command definition and  2. State entry
; (state entry is after the commands def section)
;
; 1. Command definition
; ---------------------
; Note: The commands are CASE-SENSITIVE, and so are the command names.
; The eight directions are:
;   B, DB, D, DF, F, UF, U, UB     (all CAPS)
;   corresponding to back, down-back, down, downforward, etc.
; The six buttons are:
;   a, b, c, x, y, z               (all lower case)
;   In default key config, abc are are the bottom, and xyz are on the
;   top row. For 2 button characters, we recommend you use a and b.
;   For 6 button characters, use abc for kicks and xyz for punches.
;
; Each [Command] section defines a command that you can use for
; state entry, as well as in the CNS file.
; The command section should look like:
;
;   [Command]
;   name = some_name
;   command = the_command
;   time = time (optional -- defaults to 15 if omitted)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas.
;   Directions and buttons can be preceded by special characters:
;   slash (/) - means the key must be held down
;          egs. command = /D       ;hold the down direction
;               command = /DB, a   ;hold down-back while you press a
;   tilde (~) - to detect key releases
;          egs. command = ~a       ;release the a button
;               command = ~D, F, a ;release down, press fwd, then a
;          If you want to detect "charge moves", you can specify
;          the time the key must be held down for (in game-ticks)
;          egs. command = ~30a     ;hold a for at least 30 ticks, then release
;   dollar ($) - Direction-only: detect as 4-way
;          egs. command = $D       ;will detect if D, DB or DF is held
;               command = $B       ;will detect if B, DB or UB is held
;   plus (+) - Buttons only: simultaneous press
;          egs. command = a+b      ;press a and b at the same time
;               command = x+y+z    ;press x, y and z at the same time
;   You can combine them:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;   It's recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This matches the way most
;   popular fighting games implement their command detection.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. Defaults to 15
;   if omitted
;
; If you have two or more commands with the same name, all of them will
; work. You can use it to allow multiple motions for the same move.
;
; Some common commands examples are given below.
;
; [Command] ;Quarter circle forward + x
; name = "QCF_x"
; command = ~D, DF, F, x
;
; [Command] ;Half circle back + a
; name = "HCB_a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;Two quarter circles forward + y
; name = "2QCF_y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;Tap b rapidly
; name = "5b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;Charge back, then forward + z
; name = "charge_B_F_z"
; command = ~60$B, F, z
; time = 10
; 
; [Command] ;Charge down, then up + c
; name = "charge_D_U_c"
; command = ~60$D, U, c
; time = 10
; 

;-| Button Remapping |-----------------------------------------------------
; This section lets you remap the player's buttons (to easily change the
; button configuration). The format is:
;   old_button = new_button
; If new_button is left blank, the button cannot be pressed.
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 30

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------

;-| Special Motions |------------------------------------------------------

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
command = x+y
time = 1

[Command]
name = "recovery"
command = y+z
time = 1

[Command]
name = "recovery"
command = x+z
time = 1

[Command]
name = "recovery"
command = a+b
time = 1

[Command]
name = "recovery"
command = b+c
time = 1

[Command]
name = "recovery"
command = a+c
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
command = /$B,x
time = 1

[Command]
name = "back_y"
command = /$B,y
time = 1

[Command]
name = "back_z"
command = /$B,z
time = 1

[Command]
name = "down_x"
command = /$D,x
time = 1

[Command]
name = "down_y"
command = /$D,y
time = 1

[Command]
name = "down_z"
command = /$D,z
time = 1

[Command]
name = "fwd_x"
command = /$F,x
time = 1

[Command]
name = "fwd_y"
command = /$F,y
time = 1

[Command]
name = "fwd_z"
command = /$F,z
time = 1

[Command]
name = "up_x"
command = /$U,x
time = 1

[Command]
name = "up_y"
command = /$U,y
time = 1

[Command]
name = "up_z"
command = /$U,z
time = 1

[Command]
name = "back_a"
command = /$B,a
time = 1

[Command]
name = "back_b"
command = /$B,b
time = 1

[Command]
name = "back_c"
command = /$B,c
time = 1

[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

[Command]
name = "down_c"
command = /$D,c
time = 1

[Command]
name = "fwd_a"
command = /$F,a
time = 1

[Command]
name = "fwd_b"
command = /$F,b
time = 1

[Command]
name = "fwd_c"
command = /$F,c
time = 1

[Command]
name = "up_a"
command = /$U,a
time = 1

[Command]
name = "up_b"
command = /$U,b
time = 1

[Command]
name = "up_c"
command = /$U,c
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

; Un toque ligeramente anticipado tambien puede enlazar las patadas del Reaver.
[Command]
name = "reaver_combo_a"
command = a
time = 1
buffer.time = 4

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "hold_x_combo"
command = /x
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1

;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1

;============================================================
; CAMBIO DE MODO ESPADA
;============================================================

[Command]
name = "sword_switch"
command = y+z
time = 1

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.  
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]

; PRUEBA 1007 - Agarrar espada clavada en rival (prioridad sobre Z)
[State -1, Grab Embedded Sword]
type = ChangeState
value = 2120
triggerall = RoundState = 2
triggerall = command = "z" && command != "sword_switch"
triggerall = var(20) = 4 && Ctrl && StateType = S
triggerall = NumExplod(6508) > 0 && NumExplod(6509) > 0
triggerall = EnemyNear, StateNo = 6520
triggerall = EnemyNear, Alive
triggerall = Facing != (EnemyNear, Facing)
triggerall = P2Dist X > 0
triggerall = abs(P2Dist Y) <= 5
trigger1 = P2BodyDist X <= 2 ; DISTANCIA DE ACTIVACION



; Ya no hay recuperacion automatica tras lanzar la espada.
; El sistema -2 convierte var(20) = 2 en var(20) = 4 (PERDIDA)
; cuando el proyectil 6506 termina, impacta o es bloqueado.
; Raziel permanece en modo Reaver hasta el siguiente round.

;==============================================================================
; CAMBIO DE MODO - ESPADA
;==============================================================================


;------------------------------------------------------------------------------
; CLAVAR ESPADA
; CON ESPADA -> SIN ESPADA
;------------------------------------------------------------------------------

[State -1, Plant Sword]
type = ChangeState
value = 2100

triggerall = command = "sword_switch"
triggerall = var(20) = 0
triggerall = statetype = S

trigger1 = ctrl


;------------------------------------------------------------------------------
; RECUPERAR ESPADA
; Solo si Raziel esta cerca de la Soul Reaver clavada
;------------------------------------------------------------------------------

[State -1, Take Sword]
type = ChangeState
value = 2110

; Input
triggerall = command = "sword_switch"

; La espada debe estar clavada
triggerall = var(20) = 1

; Raziel debe estar de pie y con control
triggerall = statetype = S
triggerall = ctrl

; El Helper de la espada debe existir
triggerall = NumHelper(6500) > 0

; Debe estar realmente en el estado "clavada"
triggerall = Helper(6500), StateNo = 7010

; Raziel debe estar cerca de la espada
triggerall = Abs(Helper(6500), Pos X - Pos X) <= 20

trigger1 = 1

;==============================================================================
; C CON ESPADA: 1206 -> 1207, atras+C -> 1212, adelante+C -> 1213.
;==============================================================================
[State -1, Espada launcher atras C]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown" && command != "holdup"
trigger1 = command = "back_c"
value = 1212

[State -1, Espada golpe descendente adelante C]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown" && command != "holdup"
trigger1 = command = "fwd_c"
value = 1213

[State -1, Espada primer corte C]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch"
triggerall = command != "holdback" && command != "holdfwd"
triggerall = command != "holddown" && command != "holdup"
trigger1 = command = "c"
value = 1206

; Guardar un NUEVO toque de C, no repetir por mantener el boton.
; Se registra tambien durante hitpause. El State 1206 decide si hubo acierto.
[State -1, Guardar segundo toque C]
type = VarSet
triggerall = var(20) = 0 && StateNo = 1206 && Anim = 1206
triggerall = var(28) = 1
trigger1 = command = "hold_c"
v = 28
value = 2
ignorehitpause = 1

[State -1, Habilitar segundo toque al soltar C]
type = VarSet
triggerall = var(20) = 0 && StateNo = 1206 && Anim = 1206
triggerall = var(28) = 0
trigger1 = command != "hold_c"
v = 28
value = 1
ignorehitpause = 1

; Z se interpreta segun la direccion solo con la espada en la mano.
; Adelante es relativo a Raziel (holdfwd). Y+Z conserva el cambio de modo.
[State -1, Ataques de espada de pie]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch"
triggerall = command != "holdback" && command != "holddown" && command != "holdup"
trigger1 = command = "z"
value = ifelse(command = "holdfwd", 1210, 1200)

[State -1, Combo punos y espada X]
type = ChangeState
triggerall = RoundState = 2 && var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown" && command != "holdup"
trigger1 = command = "x"
value = 1220

[State -1, Combo patadas con espada Y]
type = ChangeState
triggerall = RoundState = 2 && var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown" && command != "holdup"
trigger1 = command = "y"
value = 1230

[State -1, Estocada con giro]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown"
trigger1 = command = "b"
value = 1205

; A de pie con la espada fisica: un toque por corte.
[State -1, Primer corte con A]
type = ChangeState
triggerall = var(20) = 0 && StateType = S && Ctrl
triggerall = command != "sword_switch" && command != "holddown"
trigger1 = command = "a"
value = 1201

; Cada pulsacion nueva pide un corte mas, hasta 1204. Se pueden adelantar
; los toques durante la animacion o la pausa de impacto.
[State -1, Guardar A para el siguiente corte]
type = VarAdd
triggerall = var(20) = 0 && StateType = S
triggerall = StateNo = [1201,1203]
triggerall = Anim = StateNo
triggerall = var(26) < 1204 && var(27) = 0
triggerall = command != "sword_switch"
trigger1 = command = "hold_a"
v = 26
value = 1
ignorehitpause = 1

[State -1, Recordar si A sigue pulsado]
type = VarSet
trigger1 = StateNo = [1201,1203]
v = 27
value = (command = "hold_a")
ignorehitpause = 1

[State -1, Enlazar el siguiente corte con A]
type = ChangeState
triggerall = var(20) = 0 && StateType = S
triggerall = StateNo = [1201,1203]
triggerall = Anim = StateNo
triggerall = var(26) > StateNo
trigger1 = MoveContact
trigger2 = StateNo != 1203 && AnimElemTime(12) >= 0
trigger3 = StateNo = 1203 && AnimElemTime(14) >= 2
value = StateNo + 1

;==============================================================================
; FIRE REAVER - LANZAMIENTO DE FUEGO
; Adelante + Y
;==============================================================================

[State -1, Fire Reaver Projectile]
type = ChangeState
value = 277

triggerall = var(20) != 0
triggerall = var(21) = 1
triggerall = StateType = S
triggerall = Ctrl
triggerall = RoundState = 2

triggerall = command != "sword_switch"
triggerall = command != "holddown"
triggerall = command != "holdup"

trigger1 = command = "fwd_y"

;==============================================================================
; CAMBIO DE REAVER
; Solo disponible cuando Raziel NO tiene la espada
;==============================================================================

[State -1, Next Reaver]
type = VarSet
v = 21
value = ifelse(var(21) >= 8, 0, var(21) + 1)

; Solo sin espada
triggerall = var(20) != 0

; Z solo
triggerall = command = "z"

; No permitir que Y+Z cambie tambien el Reaver
triggerall = command != "sword_switch"

; Solo con control, de pie o permaneciendo agachado
triggerall = ctrl

; De pie: no interferir con Throw adelante/atras
trigger1 = StateType = S
trigger1 = command != "holdfwd"
trigger1 = command != "holdback"

; Agachado: Z cambia Reaver sin levantarse (tambien en diagonal)
trigger2 = StateNo = 11 && StateType = C && Anim = 11

;===========================================================================
;---------------------------------------------------------------------------

;==================================================
; COMBOS
;==================================================

[State -1, Combo 2A]
type = ChangeState
triggerall = var(20) != 0
value = 265
triggerall = stateno = 200
triggerall = movecontact
trigger1 = command = "c"

[State -1, Combo 2D]
type = ChangeState
triggerall = var(20) != 0
value = 255
triggerall = stateno = 230
triggerall = movecontact
trigger1 = command = "reaver_combo_a"

[State -1, Combo 3D]
type = ChangeState
triggerall = var(20) != 0
value = 260
triggerall = stateno = 255
triggerall = movecontact
trigger1 = command = "reaver_combo_a"

[State -1, Combo 2E]
type = ChangeState
triggerall = var(20) != 0
value = 270
triggerall = stateno = 240
triggerall = movecontact
trigger1 = command = "b"

[State -1, Combo 3E]
type = ChangeState
triggerall = var(20) != 0
value = 275
triggerall = stateno = 270
triggerall = movecontact
trigger1 = command = "b"

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = 0
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
triggerall = 0
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Throw
[State -1, Throw]
type = ChangeState
triggerall = var(20) != 0
triggerall = command != "sword_switch"
value = 800
; Y reservado; se mantiene el lanzamiento con Z + direccion
triggerall = command = "z"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 10
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H
trigger2 = command = "holdback"
trigger2 = p2bodydist X < 10
trigger2 = (p2statetype = S) || (p2statetype = C)
trigger2 = p2movetype != H

;===========================================================================
;---------------------------------------------------------------------------
; Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

;=========================
; 1A -> 2A
;=========================

[State -1, Combo 2A]
type = ChangeState
triggerall = var(20) != 0
value = 265
triggerall = stateno = 200
triggerall = movecontact
trigger1 = command = "c"

;=========================
; 1E -> 2E
;=========================

[State -1, Combo 2E]
type = ChangeState
triggerall = var(20) != 0
value = 270
triggerall = stateno = 240
triggerall = movecontact
trigger1 = command = "b"

;=========================
; 2E -> 3E
;=========================

[State -1, Combo 3E]
type = ChangeState
triggerall = var(20) != 0
value = 275
triggerall = stateno = 270
triggerall = movecontact
trigger1 = command = "b"

;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
triggerall = var(20) != 0
value = 200
triggerall = command = "c"
; C solo, no interferir con atras+C o adelante+C
triggerall = command != "holdback"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
triggerall = var(20) != 0
value = 210
triggerall = command = "back_c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
triggerall = var(20) != 0
value = 220
triggerall = command = "fwd_c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
triggerall = var(20) != 0
value = 230
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Standing Medium Kick
[State -1, Standing Medium Kick]
type = ChangeState
triggerall = var(20) != 0
value = 240
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Standing Strong Kick
;[State -1, Standing Strong Kick]
;type = ChangeState
;value = 250
;triggerall = command = "c"
;triggerall = command != "holddown"
;trigger1 = statetype = S
;trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
triggerall = var(20) != 0
; Reservado X/Y: accion heredada deshabilitada
triggerall = 0
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Medium Punch
[State -1, Crouching Medium Punch]
type = ChangeState
triggerall = var(20) != 0
; Reservado X/Y: accion heredada deshabilitada
triggerall = 0
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
; Deshabilitado: Z agachado se reserva para cambiar de Reaver.
triggerall = 0
triggerall = var(20) != 0
value = 420
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Light Kick
[State -1, Crouching Light Kick]
type = ChangeState
triggerall = var(20) != 0
value = 430
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Medium Kick
[State -1, Crouching Medium Kick]
type = ChangeState
triggerall = var(20) != 0
value = 440
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Crouching Strong Kick
[State -1, Crouching Strong Kick]
type = ChangeState
triggerall = var(20) != 0
value = 450
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
triggerall = var(20) != 0
; Reservado X/Y: accion heredada deshabilitada
triggerall = 0
value = 600
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
triggerall = var(20) != 0
; Reservado X/Y: accion heredada deshabilitada
triggerall = 0
value = 610
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
triggerall = var(20) != 0
value = 620
triggerall = command = "z"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
triggerall = var(20) != 0
value = 630
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Medium Kick
[State -1, Jump Medium Kick]
type = ChangeState
triggerall = var(20) != 0
value = 640
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Strong Kick
[State -1, Jump Strong Kick]
type = ChangeState
triggerall = var(20) != 0
value = 650
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
