; ===========================================================================
; Constants
; ===========================================================================

Ref_Checksum_String =					'S3CE'

; ---------------------------------------------------------------------------
; Clock equates
; ---------------------------------------------------------------------------

Master_Clock =						53693175
M68000_Clock =						Master_Clock/7
Z80_Clock =						Master_Clock/15
FM_Sample_Rate =					M68000_Clock/(6*6*4)
PSG_Sample_Rate =					Z80_Clock/16

; ---------------------------------------------------------------------------
; VDP addresses
; ---------------------------------------------------------------------------

VDP_data_port =						$C00000				; (8=r/w, 16=r/w)
VDP_control_port =					$C00004				; (8=r/w, 16=r/w)
VDP_counter =						$C00008
VDP_HV_counter =					VDP_counter
VDP_V_counter =						VDP_HV_counter
VDP_H_counter =						VDP_HV_counter+1

PSG_input =						$C00011

; alias from Sonic 1 (GitHub)
vdp_data_port =						VDP_data_port
vdp_control_port =					VDP_control_port
vdp_counter =						VDP_counter

psg_input =						PSG_input

; ---------------------------------------------------------------------------
; Address equates
; ---------------------------------------------------------------------------

; Z80 addresses
Z80_RAM =						$A00000				; start of Z80 RAM
Z80_RAM_end =						$A02000				; end of non-reserved Z80 RAM
Z80_bus_request =					$A11100
Z80_reset =						$A11200

; alias from Sonic 1 (GitHub)
z80_ram =						Z80_RAM
z80_ram_end =						Z80_RAM_end
z80_bus_request =					Z80_bus_request
z80_reset =						Z80_reset

; alias from Sonic 2 (GitHub)
Z80_Bus_Request =					Z80_bus_request
Z80_Reset =						Z80_reset

ym2612_a0 =						$A04000
ym2612_d0 =						$A04001
ym2612_a1 =						$A04002
ym2612_d1 =						$A04003

; ---------------------------------------------------------------------------
; I/O Area
; ---------------------------------------------------------------------------

HW_Version =						$A10001
HW_Port_1_Data =					$A10003
HW_Port_2_Data =					$A10005
HW_Expansion_Data =					$A10007
HW_Port_1_Control =					$A10009
HW_Port_2_Control =					$A1000B
HW_Expansion_Control =					$A1000D
HW_Port_1_TxData =					$A1000F
HW_Port_1_RxData =					$A10011
HW_Port_1_SCtrl =					$A10013
HW_Port_2_TxData =					$A10015
HW_Port_2_RxData =					$A10017
HW_Port_2_SCtrl =					$A10019
HW_Expansion_TxData =					$A1001B
HW_Expansion_RxData =					$A1001D
HW_Expansion_SCtrl =					$A1001F

; alias from Sonic 1 (GitHub)
z80_version =						HW_Version
z80_port_1_data =					HW_Port_1_Data
z80_port_2_data =					HW_Port_2_Data
z80_expansion_data =					HW_Expansion_Data
z80_port_1_control =					HW_Port_1_Control
z80_port_2_control =					HW_Port_2_Control
z80_expansion_control =					HW_Expansion_Control

; ---------------------------------------------------------------------------
; SRAM addresses
; ---------------------------------------------------------------------------

SRAM_access_flag =					$A130F1
Security_addr =						$A14000

; alias from Sonic 1 (GitHub)
sram_port =						SRAM_access_flag
security_addr =						Security_addr

; alias from Sonic 2 (GitHub)
Security_Addr =						Security_addr

; ---------------------------------------------------------------------------
; Level Misc
; ---------------------------------------------------------------------------

ObjectsTable_Size =					1024				; maximum objects on the level (affects RAM, even values only)
RingsTable_Size =					1024				; maximum rings on the level (affects RAM, even values only)
RingsList_Size =					63				; maximum rings being consumed at once (affects RAM)
SlottedObject_Size =					8				; number of slots used for slotted objects (affects RAM, even values only)

; ---------------------------------------------------------------------------
; PLC queues
; ---------------------------------------------------------------------------

PLCKosPlus_Queues =					4				; maximum kosinski plus queues (affects RAM)
PLCKosPlusM_Queues =					32				; maximum kosinski plus module queues (affects RAM)

; ---------------------------------------------------------------------------
;  Title Card zone names
; ---------------------------------------------------------------------------

TitleCardName_ZONE =					"ZONE"
TitleCardName_DEZ =					"DEATH EGG"

; ---------------------------------------------------------------------------
; Game mode routines
; ---------------------------------------------------------------------------

offset := Game_Modes
ptrsize := 1
idstart := 0

GameModeID_LevelSelectScreen =				id(GameMode_LevelSelectScreen)		; 0
GameModeID_LevelScreen =				id(GameMode_LevelScreen)		; 4

GameModeFlag_TitleCard =				7					; flag bit
GameModeID_TitleCard =					bit2mask(GameModeFlag_TitleCard)	; flag mask

; ---------------------------------------------------------------------------
; Player IDs
; ---------------------------------------------------------------------------

PlayerID_Sonic =					0
PlayerID_Tails =					1
PlayerID_Knuckles =					2

; ---------------------------------------------------------------------------
; Player routines (Sonic)
; ---------------------------------------------------------------------------

offset := Sonic_Index
ptrsize := 1
idstart := 0

PlayerID_Init =						id(ptr_Sonic_Init)		; 0
PlayerID_Control =					id(ptr_Sonic_Control)		; 2
PlayerID_Hurt =						id(ptr_Sonic_Hurt)		; 4
PlayerID_Death =					id(ptr_Sonic_Death)		; 6
PlayerID_Restart =					id(ptr_Sonic_Restart)		; 8

PlayerID_Drown =					id(ptr_Sonic_Drown)		; C

; ---------------------------------------------------------------------------
; Palette IDs
; ---------------------------------------------------------------------------

offset := PalPointers
ptrsize := 8
idstart := 0

; Main
PalID_Sonic =						id(PalPtr_Sonic)		; 0
PalID_WaterSonic =					id(PalPtr_WaterSonic)		; 1

; Levels
PalID_DEZ =						id(PalPtr_DEZ)			; 2
PalID_WaterDEZ =					id(PalPtr_WaterDEZ)		; 3

; ---------------------------------------------------------------------------
; Sonic animation IDs
; ---------------------------------------------------------------------------

offset := AniSonic
ptrsize := 2
idstart := 0

AniIDSonAni_Walk =					id(ptr_SonAni_Walk)		; 00
AniIDSonAni_Run =					id(ptr_SonAni_Run)		; 01
AniIDSonAni_Roll =					id(ptr_SonAni_Roll)		; 02
AniIDSonAni_Roll2 =					id(ptr_SonAni_Roll2)		; 03
AniIDSonAni_Push =					id(ptr_SonAni_Push)		; 04
AniIDSonAni_Wait =					id(ptr_SonAni_Wait)		; 05
AniIDSonAni_Balance =					id(ptr_SonAni_Balance)		; 06
AniIDSonAni_LookUp =					id(ptr_SonAni_LookUp)		; 07
AniIDSonAni_Duck =					id(ptr_SonAni_Duck)		; 08
AniIDSonAni_SpinDash =					id(ptr_SonAni_SpinDash)		; 09
AniIDSonAni_Whistle =					id(ptr_SonAni_Whistle)		; 0A (Unused)
AniIDSonAni_0B =					id(ptr_AniSonic0B)		; 0B (Unused?)
AniIDSonAni_Balance2 =					id(ptr_SonAni_Balance2)		; 0C
AniIDSonAni_Stop =					id(ptr_SonAni_Stop)		; 0D
AniIDSonAni_Float1 =					id(ptr_SonAni_Float1)		; 0E
AniIDSonAni_Float2 =					id(ptr_SonAni_Float2)		; 0F
AniIDSonAni_Spring =					id(ptr_SonAni_Spring)		; 10
AniIDSonAni_Hang =					id(ptr_SonAni_Hang)		; 11
AniIDSonAni_12 =					id(ptr_AniSonic12)		; 12
AniIDSonAni_Landing =					id(ptr_SonAni_Landing)		; 13
AniIDSonAni_Hang2 =					id(ptr_SonAni_Hang2)		; 14
AniIDSonAni_GetAir =					id(ptr_SonAni_GetAir)		; 15
AniIDSonAni_DeathBW =					id(ptr_SonAni_DeathBW)		; 16 (Unused)
AniIDSonAni_Drown =					id(ptr_SonAni_Drown)		; 17
AniIDSonAni_Death =					id(ptr_SonAni_Death)		; 18
AniIDSonAni_Hurt =					id(ptr_SonAni_Hurt)		; 19
AniIDSonAni_Hurt2 =					id(ptr_SonAni_Hurt2)		; 1A
AniIDSonAni_Slide =					id(ptr_SonAni_Slide)		; 1B
AniIDSonAni_Blank =					id(ptr_SonAni_Blank)		; 1C
AniIDSonAni_Hurt3 =					id(ptr_SonAni_Hurt3)		; 1D
AniIDSonAni_Float3 =					id(ptr_SonAni_Float3)		; 1E
AniIDSupSonAni_Transform =				id(ptr_SonAni_Transform)	; 1F
AniIDSonAni_20 =					id(ptr_AniSonic20)		; 20 (Unused?)
AniIDSonAni_21 =					id(ptr_AniSonic21)		; 21 (Unused?)
AniIDSonAni_Carry =					id(ptr_SonAni_Carry)		; 22
AniIDSonAni_Carry2 =					id(ptr_SonAni_Carry2)		; 23

; ---------------------------------------------------------------------------
; Zones
; ---------------------------------------------------------------------------

LevelID_DEZ =						0				; Death Egg
LevelID_NULL =						$FF				; NULL

; ---------------------------------------------------------------------------
; Acts
; ---------------------------------------------------------------------------

ACT_1 =							0
ACT_2 =							1
ACT_3 =							2
ACT_4 =							3

; ---------------------------------------------------------------------------
; Buttons bit numbers
; ---------------------------------------------------------------------------

button_up =						0
button_down =						1
button_left =						2
button_right =						3
button_B =						4
button_C =						5
button_A =						6
button_start =						7

; ---------------------------------------------------------------------------
; Buttons masks (1 << x == pow(2, x))
; ---------------------------------------------------------------------------

button_up_mask =					bit2mask(button_up)		; $01
button_down_mask =					bit2mask(button_down)		; $02
button_left_mask =					bit2mask(button_left)		; $04
button_right_mask =					bit2mask(button_right)		; $08
button_B_mask =						bit2mask(button_B)		; $10
button_C_mask =						bit2mask(button_C)		; $20
button_A_mask =						bit2mask(button_A)		; $40
button_start_mask =					bit2mask(button_start)		; $80

; ---------------------------------------------------------------------------
; Joypad input
; ---------------------------------------------------------------------------

btnABCS =						%11110000			; A, B, C or Start ($F0)
btnStart =						%10000000			; Start button ($80)
btnABC =						%01110000			; A, B or C ($70)
btnAC =							%01100000			; A or C ($60)
btnAB =							%01010000			; A or B ($50)
btnA =							%01000000			; A ($40)
btnBC =							%00110000			; B or C ($30)
btnC =							%00100000			; C ($20)
btnB =							%00010000			; B ($10)
btnDir =						%00001111			; Any direction ($0F)
btnDLR =						%00001110			; Down, Left or Right ($0E)
btnULR =						%00001101			; Up, Left or Right ($0D)
btnLR =							%00001100			; Left or Right ($0C)
btnUDR =						%00001011			; Up, Down or Right ($0B)
btnDR =							%00001010			; Down or Right ($0A)
btnUR =							%00001001			; Down or Right ($09)
btnR =							%00001000			; Right ($08)
btnUDL =						%00000111			; Up, Down or Left ($07)
btnDL =							%00000110			; Down or Left ($06)
btnUL =							%00000101			; Up or Left ($05)
btnL =							%00000100			; Left ($04)
btnUD =							%00000011			; Up or Down ($03)
btnDn =							%00000010			; Down ($02)
btnUp =							%00000001			; Up ($01)

; ---------------------------------------------------------------------------
; Joypad bits
; ---------------------------------------------------------------------------

bitStart =						7
bitA =							6
bitC =							5
bitB =							4
bitR =							3
bitL =							2
bitDn =							1
bitUp =							0

; ---------------------------------------------------------------------------
; Condition Code Register (CCR) bits
; ---------------------------------------------------------------------------

ccr_x_bit =						4				; extend ($10)
ccr_n_bit =						3				; negative ($08)
ccr_z_bit =						2				; zero ($04)
ccr_v_bit =						1				; overflow ($02)
ccr_c_bit =						0				; carry ($01)

; ---------------------------------------------------------------------------
; Unknown or inconsistently used offsets that are not applicable to Sonic
; ---------------------------------------------------------------------------

 enum		objoff_00=$00,objoff_01,objoff_02,objoff_03,objoff_04,objoff_05,objoff_06
 nextenum	objoff_07,objoff_08,objoff_09,objoff_0A,objoff_0B,objoff_0C,objoff_0D
 nextenum	objoff_0E,objoff_0F,objoff_10,objoff_11,objoff_12,objoff_13,objoff_14
 nextenum	objoff_15,objoff_16,objoff_17,objoff_18,objoff_19,objoff_1A,objoff_1B
 nextenum	objoff_1C,objoff_1D,objoff_1E,objoff_1F,objoff_20,objoff_21,objoff_22
 nextenum	objoff_23,objoff_24,objoff_25,objoff_26,objoff_27,objoff_28,objoff_29
 nextenum	objoff_2A,objoff_2B,objoff_2C,objoff_2D,objoff_2E,objoff_2F,objoff_30
 nextenum	objoff_31,objoff_32,objoff_33,objoff_34,objoff_35,objoff_36,objoff_37
 nextenum	objoff_38,objoff_39,objoff_3A,objoff_3B,objoff_3C,objoff_3D,objoff_3E
 nextenum	objoff_3F,objoff_40,objoff_41,objoff_42,objoff_43,objoff_44,objoff_45
 nextenum	objoff_46,objoff_47,objoff_48,objoff_49,objoff_4A,objoff_4B,objoff_4C
 nextenum	objoff_4D,objoff_4E,objoff_4F

; ---------------------------------------------------------------------------
; Property of all objects
; ---------------------------------------------------------------------------

object_size_bits =					6
object_size =						$50				; the size of an object's status table entry (affects RAM, even values only)
next_object =						object_size

; ---------------------------------------------------------------------------
; Object variables
; ---------------------------------------------------------------------------

	dsset objoff_00									; pretend we're in the RAM

code_addr						ds.l 1				; long ; address of the current object code
render_flags						ds.b 1				; bitfield for x/y flip, display mode
routine							ds.b 1				; byte ; routine number
height_pixels						ds.b 1				; byte ; display height / 2
width_pixels						ds.b 1				; byte ; display width / 2
priority						ds.w 1				; word ; sprite stack priority -- 0 is front
art_tile						ds.w 1				; word ; PCCVH AAAAAAAAAAA ; P = priority, CC = palette line, V = y-flip; H = x-flip, A = starting cell index of art
mappings_addr						ds.l 1				; long ; mappings address
x_pos							ds.l 1				; word, or long when extra precision is required
x_sub =							x_pos+2				; word
y_pos							ds.l 1				; word, or long when extra precision is required
y_sub =							y_pos+2				; word
mainspr_childsprites =					y_sub				; word ; amount of child sprites

; ---------------------------------------------------------------------------
; Movement and animation object variables
; ---------------------------------------------------------------------------

x_vel							ds.w 1				; word ; x-axis velocity
y_vel							ds.w 1				; word ; y-axis velocity
							ds.w 1				; skip ground_vel, boss_saved_player, boss_invulnerability_timer
y_radius						ds.b 1				; byte ; collision height / 2
x_radius						ds.b 1				; byte ; collision width / 2
anim							ds.b 1				; byte ; current animation
prev_anim						ds.b 1				; byte ; when this isn't equal to anim the animation restarts
mapping_frame						ds.b 1				; byte ; current frame displayed
anim_frame						ds.b 1				; byte
anim_frame_timer					ds.b 1				; byte
							ds.b 1				; skip double_jump_property
angle							ds.w 1				; byte/word ; angle about axis into plane of the screen (00 = vertical, 360 degrees = 256)

; ---------------------------------------------------------------------------
; Extended object variables
; ---------------------------------------------------------------------------

collision_type						ds.b 1				; byte ; collision type
collision_property					ds.b 1				; byte ; usage varies, bosses use it as a hit counter
collision_height					ds.b 1				; byte ; collision height / 2
collision_width						ds.b 1				; byte ; collision width / 2
status							ds.b 1				; byte ; orientation or mode
shield_reaction						ds.b 1				; byte ; bit 3 = bounces off shield, bit 4 = negated by fire shield, bit 5 = negated by lightning shield, bit 6 = negated by bubble shield
subtype							ds.w 1				; word ; object subtype
.byte =							subtype+1			; byte ; object subtype
wait_timer						ds.w 1				; word ; object timer
animations_addr						ds.l 1				; long ; animations address
wait_addr						ds.l 1				; long ; custom object code address
state_flags						ds.b 1				; byte
count							ds.b 1				; byte
ros_prev_frame						ds.b 1				; byte
ros_bit							ds.b 1				; byte ; the bit to be cleared when an object is destroyed if the ROS flag is set
routine_secondary =					*				; byte ; secondary routine number
ros_addr						ds.w 1				; word ; the RAM address whose bit to clear when an object is destroyed if the ROS flag is set
							ds.b 8				; unused
parent =						*				; word ; address of the object that owns or spawned this one, if applicable
child_dx						ds.b 1				; byte ; X offset of child relative to parent
child_dy						ds.b 1				; byte ; Y offset of child relative to parent
parent4							ds.w 1				; word
parent3							ds.w 1				; word ; parent of child objects
parent2 =						*				; word ; several objects use this instead
respawn_addr						ds.w 1				; word ; address of this object's entry in the respawn table

	dsreset										; stop pretending and reset the program counter

; ---------------------------------------------------------------------------
; Animate Raw subroutine object variables
; ---------------------------------------------------------------------------

aniraw_frame_timer =					wait_timer			; byte ; used by Animate_RawGetFaster and Animate_RawGetSlower
aniraw_wait_timer =					wait_timer+1			; byte ; used by Animate_RawGetFaster and Animate_RawGetSlower

; ---------------------------------------------------------------------------
; Create child object subroutine object variables
; ---------------------------------------------------------------------------

setup_addr =						objoff_40			; long

; ---------------------------------------------------------------------------
; Move sprite circular subroutine object variables
; ---------------------------------------------------------------------------

circular_radius =					objoff_3C			; word ; used by MoveSprite_Circular
circular_angle =					objoff_3E			; byte/word

; ---------------------------------------------------------------------------
; Swing object subroutine object variables
; ---------------------------------------------------------------------------

swing_xmax =						objoff_3A			; word
swing_xacc =						objoff_3C			; word
swing_ymax =						objoff_3E			; word
swing_yacc =						objoff_40			; word

; ---------------------------------------------------------------------------
; Palette rotation script 2 subroutine object variables
; ---------------------------------------------------------------------------

palrotation_frame_timer =				objoff_3C			; byte
palrotation_frame =					objoff_3D			; byte

; ---------------------------------------------------------------------------
; Bosses object variables
; ---------------------------------------------------------------------------

boss_saved_player =					objoff_1C			; byte ; save player RAM address
boss_invulnerability_timer =				objoff_1D			; byte ; flash time
boss_saved_collision =					objoff_25			; byte ; restore boss collision after hit
boss_saved_mus =					angle				; byte ; used primarily by loc_85CA4 which is used by cutscene knuckles, and most of the boss objects
boss_state_flags =					angle+1				; byte
boss_hitcount =						collision_property		; byte ; usage varies, bosses use it as a hit counter
boss_x_boundary =					objoff_3A			; word

; ---------------------------------------------------------------------------
; Player object variables
; ---------------------------------------------------------------------------

	dsset objoff_25									; pretend we're in the RAM

ground_vel =						objoff_1C			; word ; overall velocity along ground, not updated when in the air
double_jump_property					ds.b 1				; byte ; remaining frames of flight / 2 for Tails, gliding-related for Knuckles
							ds.b 1				; skip angle
flip_angle						ds.b 1				; byte ; angle about horizontal axis (360 degrees = 256)
							ds.b 5				; skip collision_type, collision_property, collision_height, collision_width, status
status_secondary					ds.b 1				; byte
air_left						ds.b 1				; byte
flip_type						ds.b 1				; byte ; bit 7 set means flipping is inverted, lower bits control flipping type
object_control						ds.b 1				; byte ; bit 0 set means character can jump out, bit 7 set means he can't
double_jump_flag					ds.b 1				; byte ; meaning depends on current character
flips_remaining						ds.b 1				; byte
flip_speed						ds.b 1				; byte
move_lock						ds.w 1				; word ; horizontal control lock, counts down to 0
invulnerability_timer					ds.b 1				; byte ; decremented every frame
invincibility_timer					ds.b 1				; byte ; decremented every 8 frames
speed_shoes_timer					ds.b 1				; byte ; decremented every 8 frames
status_tertiary						ds.b 1				; byte
character_id						ds.b 1				; byte ; 0 for Sonic, 1 for Tails, 2 for Knuckles
scroll_delay_counter					ds.b 1				; byte ; incremented each frame the character is looking up/down, camera starts scrolling when this reaches 120
next_tilt						ds.b 1				; byte ; angle on ground in front of character
tilt							ds.b 1				; byte ; angle on ground
stick_to_convex						ds.b 1				; byte ; used to make character stick to convex surfaces such as the rotating discs in CNZ
spin_dash_flag						ds.b 1				; byte ; bit 1 indicates spin dash, bit 7 indicates forced roll
restart_timer =						*				; word
spin_dash_counter					ds.w 1				; word
jumping							ds.b 1				; byte
							ds.b 7				; unused
interact						ds.w 1				; word ; RAM address of the last object the character stood on
default_y_radius					ds.b 1				; byte ; default value of y_radius
default_x_radius					ds.b 1				; byte ; default value of x_radius
top_solid_bit						ds.b 1				; byte ; the bit to check for top solidity (either $C or $E)
lrb_solid_bit						ds.b 1				; byte ; the bit to check for left/right/bottom solidity (either $D or $F)

	dsreset										; stop pretending and reset the program counter

; ---------------------------------------------------------------------------
; Object variables
; Alias from Sonic 1 (GitHub)
; ---------------------------------------------------------------------------

; universal
obId =							code_addr			; long
obRender =						render_flags			; byte ; bitfield for x/y flip, display mode
obRoutine =						routine				; byte ; routine number
obHeight =						height_pixels			; byte ; display height / 2
obWidth =						width_pixels			; byte ; display width / 2
obPriority =						priority			; word ; sprite stack priority -- 0 is front
obGfx =							art_tile			; word ; PCCVH AAAAAAAAAAA ; P = priority, CC = palette line, V = y-flip; H = x-flip, A = starting cell index of art
obMap =							mappings_addr			; long ; mappings address
obX =							x_pos				; word/long ; x-axis position
obY =							y_pos				; word/long ; y-axis position
obVelX =						x_vel				; word ; x-axis velocity
obVelY =						y_vel				; word ; y-axis velocity
obInertia =						ground_vel			; word ; potential speed
obAnim =						anim				; byte ; current animation
obPrevAni =						prev_anim			; byte ; when this isn't equal to anim the animation restarts
obFrame =						mapping_frame			; byte ; current frame displayed
obAniFrame =						anim_frame			; byte
obTimeFrame =						anim_frame_timer		; byte
obAngle =						angle				; byte/word
obColType =						collision_type			; byte ; collision type
obColProp =						collision_property		; byte ; usage varies, bosses use it as a hit counter
obStatus =						status				; byte ; orientation or mode
ob2ndRout =						routine_secondary		; byte ; secondary routine number
obSubtype =						subtype				; word ; object subtype
obTimer =						wait_timer			; word ; object timer
obParent =						parent				; word ; parent of child objects
obParent4 =						parent4				; word ; parent of child objects
obParent3 =						parent3				; word ; parent of child objects
obParent2 =						parent2				; word ; parent of child objects
obRespawnNo =						respawn_addr			; word ; address of this object's entry in the respawn table

; ---------------------------------------------------------------------------
; Object variables
; Alias from Sonic 2 (GitHub)
; ---------------------------------------------------------------------------

; universal
id =							code_addr			; long
x_pixel =						x_pos				; word ; x-coordinate for objects using screen positioning
y_pixel =						y_pos				; word ; y-coordinate for objects using screen positioning
anim_frame_duration =					anim_frame_timer		; byte
respawn_index =						respawn_addr			; word ; the address of this object's entry in the respawn table

; player
inertia =						ground_vel			; word ; overall velocity along ground, not updated when in the air
flip_turned =						flip_type			; byte ; bit 7 set means flipping is inverted, lower bits control flipping type
obj_control =						object_control			; byte ; bit 0 set means character can jump out, bit 7 set means he can't
invulnerable_time =					invulnerability_timer		; byte ; decremented every frame
invincibility_time =					invincibility_timer		; byte ; decremented every 8 frames
speedshoes_time =					speed_shoes_timer		; byte ; decremented every 8 frames
spindash_flag =						spin_dash_flag			; byte ; bit 1 indicates spin dash, bit 7 indicates forced roll
spindash_counter =					spin_dash_counter		; word
restart_countdown =					spin_dash_counter		; word

; boss
boss_invulnerable_time =				boss_invulnerability_timer	; byte ; flash time
boss_hitcount2 =					boss_hitcount			; byte ; usage varies, bosses use it as a hit counter

; ---------------------------------------------------------------------------
; When childsprites are activated (i.e. bit #6 of render_flags set)
; ---------------------------------------------------------------------------

	dsset x_vel									; pretend we're in the RAM

subspr_data =						*
sub2_x_pos						ds.w 1				; (2 bytes) ; x_vel
sub2_y_pos						ds.w 1				; (2 bytes) ; y_vel
							ds.b 1				; even ; boss_saved_player
sub2_mapframe						ds.b 1				; (1 byte)
subspr_data_end =					*

sub3_x_pos						ds.w 1				; (2 bytes) ; y_radius and x_radius
sub3_y_pos						ds.w 1				; (2 bytes) ; anim and prev_anim
							ds.b 1				; even ; mapping_frame
sub3_mapframe						ds.b 1				; (1 byte) ; anim_frame
sub4_x_pos						ds.w 1				; (2 bytes) ; anim_frame_timer and boss_saved_collision
sub4_y_pos						ds.w 1				; (2 bytes) ; angle
							ds.b 1				; even ; collision_flags
sub4_mapframe						ds.b 1				; (1 byte) ; collision_property
sub5_x_pos						ds.w 1				; (2 bytes) ; status and shield_reaction
sub5_y_pos						ds.w 1				; (2 bytes) ; subtype
							ds.b 1				; even
sub5_mapframe						ds.b 1				; (1 byte)
sub6_x_pos						ds.w 1				; (2 bytes)
sub6_y_pos						ds.w 1				; (2 bytes)
							ds.b 1				; even
sub6_mapframe						ds.b 1				; (1 byte)
sub7_x_pos						ds.w 1				; (2 bytes)
sub7_y_pos						ds.w 1				; (2 bytes)
							ds.b 1				; even
sub7_mapframe						ds.b 1				; (1 byte)
sub8_x_pos						ds.w 1				; (2 bytes)
sub8_y_pos						ds.w 1				; (2 bytes)
							ds.b 1				; even
sub8_mapframe						ds.b 1				; (1 byte)
sub9_x_pos						ds.w 1				; (2 bytes)
sub9_y_pos						ds.w 1				; (2 bytes)
							ds.b 1				; even
sub9_mapframe						ds.b 1				; (1 byte)
subA_x_pos						ds.w 1				; (2 bytes)
subA_y_pos						ds.w 1				; (2 bytes)
							ds.b 1				; even
subA_mapframe						ds.b 1				; (1 byte)
subspr_data_last =					*

	dsreset										; stop pretending and reset the program counter

; ---------------------------------------------------------------------------
; Property of all child sprites
; ---------------------------------------------------------------------------

subspr_size =						subspr_data_end-subspr_data	; size
next_subspr =						subspr_size
subspr_total =						(subspr_data_last-subspr_data)/subspr_size

; ---------------------------------------------------------------------------
; Bits 3-6 of an object's status after a SolidObject call is a
; bitfield with the following meaning:
; ---------------------------------------------------------------------------

p1_standing_bit =					3
p2_standing_bit =					p1_standing_bit + 1
p1_standing =						bit2mask(p1_standing_bit)
p2_standing =						bit2mask(p2_standing_bit)
pushing_bit_delta =					2
p1_pushing_bit =					p1_standing_bit + pushing_bit_delta
p2_pushing_bit =					p1_pushing_bit + 1
p1_pushing =						bit2mask(p1_pushing_bit)
p2_pushing =						bit2mask(p2_pushing_bit)
standing_mask =						p1_standing|p2_standing
pushing_mask =						p1_pushing|p2_pushing

; ---------------------------------------------------------------------------
; The high word of d6 after a SolidObject call is a bitfield
; with the following meaning:
; ---------------------------------------------------------------------------

p1_touch_side_bit =					0
p2_touch_side_bit =					p1_touch_side_bit + 1
p1_touch_side =						bit2mask(p1_touch_side_bit)
p2_touch_side =						bit2mask(p2_touch_side_bit)
touch_side_mask =					p1_touch_side|p2_touch_side
p1_touch_bottom_bit =					p1_touch_side_bit + pushing_bit_delta
p2_touch_bottom_bit =					p1_touch_bottom_bit + 1
p1_touch_bottom =					bit2mask(p1_touch_bottom_bit)
p2_touch_bottom =					bit2mask(p2_touch_bottom_bit)
touch_bottom_mask =					p1_touch_bottom|p2_touch_bottom
p1_touch_top_bit =					p1_touch_bottom_bit + pushing_bit_delta
p2_touch_top_bit =					p1_touch_top_bit + 1
p1_touch_top =						bit2mask(p1_touch_top_bit)
p2_touch_top =						bit2mask(p2_touch_top_bit)
touch_top_mask =					p1_touch_top|p2_touch_top

; ---------------------------------------------------------------------------
; Sprite priority
; ---------------------------------------------------------------------------

priority_0 =						sprite_priority(0)		; high priority
priority_1 =						sprite_priority(1)
priority_2 =						sprite_priority(2)
priority_3 =						sprite_priority(3)
priority_4 =						sprite_priority(4)
priority_5 =						sprite_priority(5)
priority_6 =						sprite_priority(6)
priority_7 =						sprite_priority(7)		; low priority

; ---------------------------------------------------------------------------
; Sprite render screen bits
; ---------------------------------------------------------------------------

render_flags.x_flip =					0				; sprite mirrored horizontally
render_flags.y_flip =					1				; sprite mirrored vertically
render_flags.level =					2				; move with level

render_flags.static_mappings =				5				; mappings pointer points directly to a lone sprite piece instead of a list of sprites
render_flags.multi_sprite =				6				; object SST holds metadata for multiple sprites
render_flags.on_screen =				7				; object is on-screen and was rendered on the previous frame

; ---------------------------------------------------------------------------
; Player status bits
; ---------------------------------------------------------------------------

status.player.x_flip =					render_flags.x_flip		; facing left
status.player.in_air =					1				; airborne
status.player.rolling =					2				; spinning, i.e. jumping or rolling
status.player.on_object =				3				; stood on an object rather than the level
status.player.rolljumping =				4				; jumping whilst rolling; locks the player's controls
status.player.pushing =					5				; pressing against an object
status.player.underwater =				6				; submersed
status.player.prevent_tails_respawn =			7				; prevents AI Tails from respawning

; ---------------------------------------------------------------------------
; Player status secondary bits
; ---------------------------------------------------------------------------

status_secondary.shield =				0
status_secondary.invincible =				1
status_secondary.speed_shoes =				2

status_secondary.fire_shield =				4
status_secondary.lightning_shield =			5
status_secondary.bubble_shield =			6
status_secondary.sliding =				7

; ---------------------------------------------------------------------------
; Player shield reaction bits
; ---------------------------------------------------------------------------

shield_reaction.shield =				0
shield_reaction.invincible =				1
shield_reaction.speed_shoes =				2
shield_reaction.all_shields =				3
shield_reaction.fire_shield =				4
shield_reaction.lightning_shield =			5
shield_reaction.bubble_shield =				6

; ---------------------------------------------------------------------------
; Player control bits
; ---------------------------------------------------------------------------

object_control.lock_control =				0				; player control is disabled
object_control.no_animation =				1				; animation is disabled

object_control.bit4 =					4				; ???
object_control.ignore_touch =				5				; player collision is disabled
object_control.ignore_walls =				6				; wall collision is disabled
object_control.no_interaction =				7				; interaction is disabled

; ---------------------------------------------------------------------------
; Object status bits
; ---------------------------------------------------------------------------

status.npc.x_flip =					render_flags.x_flip		; facing right ; used by Animate_Sprite
status.npc.y_flip =					render_flags.y_flip		; facing up ; used by Animate_Sprite
status.npc.dplc_slot =					2				; set if DPLC is used ; used by SetUp_ObjAttributesSlotted
status.npc.p1_standing =				3				; stood on by player 1
status.npc.p2_standing =				4				; stood on by player 2
status.npc.p1_pushing =					5				; pushed by player 1
status.npc.p2_pushing =					6				; pushed by player 2
status.npc.no_balancing =				7				; prevents player from performing their balancing animation whilst stood upon this object

; bosses
status.npc.touch =					6				; set if a player hit the boss
status.npc.defeated =					7				; set if a player defeated the enemy or boss

; ---------------------------------------------------------------------------
; Object collision variables
; ---------------------------------------------------------------------------

offset := Touch_Index
ptrsize := 1
idstart := 2

collision_type.npc.none =				0				; 00
collision_type.npc.touch =				id(ptr_Touch_Enemy)		; 02
collision_type.npc.hurt =				id(ptr_Touch_Harmful)		; 04
collision_type.npc.double =				id(ptr_Touch_ChkDouble)		; 06
collision_type.npc.ring =				id(ptr_Touch_Ring)		; 08
collision_type.npc.monitor =				id(ptr_Touch_Monitor)		; 0A

; ---------------------------------------------------------------------------
; Object respawn bits
; ---------------------------------------------------------------------------

respawn_addr.state =					7				; remember object state

; ---------------------------------------------------------------------------
; Boss boundary bit numbers
; ---------------------------------------------------------------------------

; functions (boss_state_flags)
boss_music_bit =					0
boss_lock_y_bit =					1
boss_lock_x_bit =					2

boss_side_x_bit =					6
boss_side_y_bit =					7

; ---------------------------------------------------------------------------
; Water wind tunnels bits
; ---------------------------------------------------------------------------

WindTunnel_holding_flag.player_1 =			0

; ---------------------------------------------------------------------------
; Display text on the plane variables
; ---------------------------------------------------------------------------

draw_planetext.end =					$FF				; stop loading characters flag (1 byte)
draw_planetext.calcxpos =				$FE				; calc center position flag (2 byte)
draw_planetext.palette_line_0 =				$F2				; set palette line 0 flag (1 byte)
draw_planetext.palette_line_1 =				$F3				; set palette line 1 flag (1 byte)
draw_planetext.palette_line_2 =				$F4				; set palette line 2 flag (1 byte)
draw_planetext.palette_line_3 =				$F5				; set palette line 3 flag (1 byte)
draw_planetext.nextline =				$80				; next line on the plane flag (1 byte)

; ---------------------------------------------------------------------------
; Universal (used on all standard levels)
; ---------------------------------------------------------------------------

ArtTile_VRAM_Start =					0
ArtTile_SpikesSprings =					$484
ArtTile_Monitors =					$4AC
ArtTile_Explosion =					$5A0
ArtTile_StarPost =					$5E4
ArtTile_Sonic =						$680
ArtTile_Ring =						$6BC
ArtTile_Ring_Spill =					ArtTile_Ring+4
ArtTile_Ring_Sparks =					ArtTile_Ring+8
ArtTile_HUD =						$6C8
ArtTile_Shield =					$79C
ArtTile_Shield_Sparks =					ArtTile_Shield+$1F
ArtTile_DashDust =					$7E0

; ---------------------------------------------------------------------------
; Values for the type and rwd argument
; ---------------------------------------------------------------------------

VRAM =							%100001
CRAM =							%101011
VSRAM =							%100101

READ =							%001100
WRITE =							%000111
DMA =							%100111

; ---------------------------------------------------------------------------
; Screen sizes
; ---------------------------------------------------------------------------

tile_width =						8
tile_height =						8
block_width =						tile_width*2
block_height =						tile_height*2
chunk_width =						block_width*4
chunk_height =						block_height*4
screen_width =						tile_width*40			; H40 mode
screen_height =						tile_height*28			; V28 mode
gameplay_plane_width =					tile_width*64			; 64x32 plane size
gameplay_plane_height =					tile_height*32			; 64x32 plane size

; ---------------------------------------------------------------------------
; The VDP's sprite coordinates place the top-left pixel of the screen at $80,$80,
; these constants are to help deobfuscate that
; ---------------------------------------------------------------------------

sprite_left_boundary =					$80
sprite_top_boundary =					$80

; ---------------------------------------------------------------------------
; VRAM and tile art base addresses
; VRAM Reserved regions
; ---------------------------------------------------------------------------

VRAM_Plane_A_Name_Table =				$C000				; extends until $CFFF
VRAM_Window_Name_Table =				VRAM_Plane_A_Name_Table		; extends until $CFFF
VRAM_Plane_B_Name_Table =				$E000				; extends until $EFFF
VRAM_Tile_Size =					8*8/2				; 8x8 size
VRAM_Plane_Table_Size =					(512/8)*(256/8)*2		; 64 cells x 32 cells x 2 bytes per cell
VRAM_Sprite_Attribute_Table =				$F800				; extends until $FA7F
VRAM_Sprite_Attribute_Table_Size =			$280				; 640 bytes
VRAM_Horiz_Scroll_Table =				$F000				; extends until $FF7F
VRAM_Horiz_Scroll_Table_Size =				224*2*2				; 224 lines * 2 bytes per entry * 2 PNTs

; alias from Sonic 1 (GitHub)
vram_fg =						VRAM_Plane_A_Name_Table		; foreground namespace
vram_window =						VRAM_Window_Name_Table		; window namespace
vram_bg =						VRAM_Plane_B_Name_Table		; background namespace
vram_hscroll =						VRAM_Horiz_Scroll_Table		; horizontal scroll table
vram_sprites =						VRAM_Sprite_Attribute_Table	; sprite table
tile_size =						VRAM_Tile_Size			; 8x8 size
plane_size_64x32 =					VRAM_Plane_Table_Size		; 64 cells x 32 cells x 2 bytes per cell

; ---------------------------------------------------------------------------
; Colors
; ---------------------------------------------------------------------------

cBlack =						0				; color black
cWhite =						$EEE				; color white
cBlue =							$E00				; color blue
cGreen =						$E0				; color green
cRed =							$E				; color red
cYellow =						cGreen+cRed			; color yellow
cAqua =							cGreen+cBlue			; color aqua
cMagenta =						cBlue+cRed			; color magenta

; ---------------------------------------------------------------------------
; Art tile stuff
; ---------------------------------------------------------------------------

flip_x =						(1<<11)
flip_y =						(1<<12)
flip_bit_x =						3
flip_bit_y =						4
palette_bit_0 =						5
palette_bit_1 =						6
palette_line0 =						(0<<13)
palette_line_0 =					(0<<13)
palette_line1 =						(1<<13)
palette_line_1 =					(1<<13)
palette_line2 =						(2<<13)
palette_line_2 =					(2<<13)
palette_line3 =						(3<<13)
palette_line_3 =					(3<<13)
palette_line_size =					16*2				; 16 word entries
high_priority_bit =					7
high_priority =						bit2mask16(15)
palette_mask =						$6000
tile_mask =						$7FF
nontile_mask =						$F800
drawing_mask =						$7FFF

; ---------------------------------------------------------------------------
; Animation flags
; ---------------------------------------------------------------------------

afEnd =							$FF				; return to beginning of animation
afBack =						$FE				; go back (specified number) bytes
afChange =						$FD				; run specified animation
afRoutine =						$FC				; increment routine counter and continue load next anim bytes
afReset =						$FB				; move offscreen for remove (Using the Sprite_OnScreen_Test, etc.)
af2ndRoutine =						$FA				; increment 2nd routine counter

aniXFlip =						$20				; horizontally mirrors the current frame
aniYFlip =						$40				; vertically mirrors the current frame

; ---------------------------------------------------------------------------
; Animation Raw flags
; ---------------------------------------------------------------------------

arfIndex =						$FF				; go to animate raw index
arfEnd =						$FE				; return to beginning of animation
arfChange =						$FC				; run specified animation (specified offset)
arfJump =						$FA				; jump from wait_addr

; ---------------------------------------------------------------------------
; Subroutine constants
; ---------------------------------------------------------------------------

; main
JoypadInit =						Init_Controllers		; alias from Sonic 1/2 (Hivebrain/GitHub)
ReadJoypads =						Poll_Controllers		; alias from Sonic 1/2 (Hivebrain/GitHub)
Joypad_Read =						Poll_Controller			; alias from Sonic 2 (GitHub)
VDPSetupGame =						Init_VDP			; alias from Sonic 1/2 (Hivebrain/GitHub)
InitDMAQueue =						Init_DMA_Queue			; alias from Sonic 2 (GitHub)
ProcessDMAQueue =					Process_DMA_Queue		; alias from Sonic 1/2 (Hivebrain/GitHub)
QueueDMATransfer =					Add_To_DMA_Queue		; alias from Sonic 1/2 (Hivebrain/GitHub)
ClearScreen =						Clear_DisplayData		; alias from Sonic 1/2 (Hivebrain/GitHub)
ShowVDPGraphics =					Plane_Map_To_VRAM		; alias from Sonic 1 (Hivebrain)
PlaneMapToVRAM =					Plane_Map_To_VRAM		; alias from Sonic 2 (GitHub)
TilemapToVRAM =						Plane_Map_To_VRAM		; alias from Sonic 1 (GitHub)
PlaneMapToVRAM2 =					Plane_Map_To_VRAM_2		; alias from Sonic 2 (GitHub)
PlaneMapToVRAM3 =					Plane_Map_To_VRAM_3		; alias from Sonic 2 (GitHub)
EniDec =						Eni_Decomp			; alias from Sonic 1/2 (Hivebrain/GitHub)
KosPlusDec =						KosPlus_Decomp			; alias from Sonic 1/2 (Hivebrain/GitHub)
Pal_FadeTo =						Pal_FadeFromBlack		; alias from Sonic 1 (Hivebrain)
PaletteFadeIn =						Pal_FadeFromBlack		; alias from Sonic 1 (GitHub)
Pal_FadeIn =						Pal_FromBlack			; alias from Sonic 1 (Hivebrain)
FadeIn_FromBlack =					Pal_FromBlack			; alias from Sonic 1 (GitHub)
Pal_FadeFrom =						Pal_FadeToBlack			; alias from Sonic 1 (Hivebrain)
PaletteFadeOut =					Pal_FadeToBlack			; alias from Sonic 1 (GitHub)
Pal_FadeOut =						Pal_ToBlack			; alias from Sonic 1 (Hivebrain)
FadeOut_ToBlack =					Pal_ToBlack			; alias from Sonic 1 (GitHub)
Pal_FromBlackWhite =					Pal_FadeFromWhite		; alias from S3K Disassembly (2011)
PalLoad1 =						LoadPalette			; alias from Sonic 1 (Hivebrain)
PalLoad_Fade =						LoadPalette			; alias from Sonic 1 (GitHub)
PalLoad_ForFade =					LoadPalette			; alias from Sonic 2 (GitHub)
PalLoad2 =						LoadPalette_Immediate		; alias from Sonic 1 (Hivebrain)
PalLoad =						LoadPalette_Immediate		; alias from Sonic 1 (GitHub)
PalLoad_Now =						LoadPalette_Immediate		; alias from Sonic 2 (GitHub)
PalLoad3_Water =					LoadPalette2			; alias from Sonic 1 (Hivebrain)
PalLoad_Fade_Water =					LoadPalette2			; alias from Sonic 1 (GitHub)
PalLoad_Water_Now =					LoadPalette2			; alias from Sonic 2 (GitHub)
PalLoad4_Water =					LoadPalette2_Immediate		; alias from Sonic 1 (Hivebrain)
PalLoad_Water =						LoadPalette2_Immediate		; alias from Sonic 1 (GitHub)
PalLoad_Water_ForFade =					LoadPalette2_Immediate		; alias from Sonic 2 (GitHub)
DelayProgram =						Wait_VSync			; alias from Sonic 1 (Hivebrain)
WaitForVBla =						Wait_VSync			; alias from Sonic 1 (GitHub)
WaitForVint =						Wait_VSync			; alias from Sonic 2 (GitHub)
RandomNumber =						Random_Number			; alias from Sonic 1/2 (Hivebrain/GitHub)
Animate_SpriteIrregularDelay =				Animate_SpriteMultiDelay	; alias from Sonic 3K (GitHub)
CalcAngle =						GetArcTan			; alias from Sonic 1/2 (Hivebrain/GitHub)
CalcSine =						GetSineCosine			; alias from Sonic 1/2 (Hivebrain/GitHub)
PauseGame =						Pause_Game			; alias from Sonic 1/2 (Hivebrain/GitHub)

; objects
RunObjects =						Process_Objects			; alias from Sonic 2 (GitHub)
ObjectsLoad =						Process_Objects			; alias from Sonic 1 (Hivebrain)
ExecuteObjects =					Process_Objects			; alias from Sonic 1 (GitHub)
BuildSprites =						Render_Sprites			; alias from Sonic 1/2 (Hivebrain/GitHub)
AddPoints =						HUD_AddToScore			; alias from Sonic 1/2 (Hivebrain/GitHub)
AnimateSprite =						Animate_Sprite			; alias from Sonic 1/2 (Hivebrain/GitHub)
ObjectFall =						MoveSprite			; alias from Sonic 1 (Hivebrain)
ObjectMoveAndFall =					MoveSprite			; alias from Sonic 2 (GitHub)
SpeedToPos =						MoveSprite2			; alias from Sonic 1 (Hivebrain)
ObjectMove =						MoveSprite2			; alias from Sonic 2 (GitHub)
DisplaySprite =						Draw_Sprite			; alias from Sonic 1/2 (Hivebrain/GitHub)
DeleteObject =						Delete_Current_Object		; alias from Sonic 1/2 (Hivebrain/GitHub)
DeleteObject2 =						Delete_Referenced_Object	; alias from Sonic 1/2 (Hivebrain/GitHub)
DeleteChild =						Delete_Referenced_Object	; alias from Sonic 1 (GitHub)
Delete_Current_Sprite =					Delete_Current_Object		; alias from Sonic 3K (GitHub)
Delete_Referenced_Sprite =				Delete_Referenced_Object	; alias from Sonic 3K (GitHub)
Go_Delete_Sprite =					Go_Delete_Object		; alias from Sonic 3K (GitHub)
Go_Delete_Sprite_2 =					Go_Delete_Object_2		; alias from Sonic 3K (GitHub)
Go_Delete_Sprite_3 =					Go_Delete_Object_3		; alias from Sonic 3K (GitHub)
SingleObjLoad =						Create_New_Object		; alias from Sonic 1 (Hivebrain)
SingleObjLoad2 =					Create_New_Object_3		; alias from Sonic 1 (Hivebrain)
FindFreeObj =						Create_New_Object		; alias from Sonic 1 (GitHub)
FindNextFreeObj =					Create_New_Object_3		; alias from Sonic 1 (GitHub)
Create_New_Sprite =					Create_New_Object		; alias from Sonic 3K (GitHub)
Create_New_Sprite3 =					Create_New_Object_3		; alias from Sonic 3K (GitHub)
Create_New_Sprite4 =					Create_New_Object_4		; alias from Sonic 3K (GitHub)
AllocateObject =					Create_New_Object		; alias from Sonic 2/3K (GitHub)
AllocateObjectAfterCurrent =				Create_New_Object_3		; alias from Sonic 2/3K (GitHub)
Find_Sonic =						Find_SonicObject		; alias for SCE
Find_SonicTails =					Find_SonicObject		; alias from Sonic 3K (GitHub)
Find_SonicTails8Way =					Find_Sonic8Way			; alias from Sonic 3K (GitHub)
Obj_GetOrientationToPlayer =				Find_SonicObject		; alias from Sonic 2 (GitHub)
Shot_ObjectInSonic =					Shot_Object			; alias for SCE
MarkObjGone =						Sprite_OnScreen_Test		; alias from Sonic 1/2 (Hivebrain/GitHub)
RememberState =						Sprite_OnScreen_Test		; alias from Sonic 1 (GitHub)
MarkObjGone_Collision =					Sprite_CheckDeleteTouch3	; alias for SCE
RememberState_Collision =				Sprite_CheckDeleteTouch3	; alias for SCE
Sprite_OnScreen_Test_Collision =			Sprite_CheckDeleteTouch3	; alias for SCE
Sprite_OnScreen_Test2_Collision =			Sprite_CheckDeleteTouch3.skipxpos	; alias for SCE
ObjHitFloor =						ObjCheckFloorDist		; alias from Sonic 1 (Hivebrain)
ObjFloorDist =						ObjCheckFloorDist		; alias from Sonic 1 (GitHub)
ObjHitFloor2 =						ObjCheckFloorDist2		; alias from Sonic 1 (Hivebrain)
ObjFloorDist2 =						ObjCheckFloorDist2		; alias from Sonic 1 (GitHub)
ObjHitWallRight =					ObjCheckRightWallDist		; alias from Sonic 1 (GitHub)
ObjHitCeiling =						ObjCheckCeilingDist		; alias from Sonic 1 (GitHub)
ObjHitWallLeft =					ObjCheckLeftWallDist		; alias from Sonic 1 (GitHub)
ObjHitFloor_DoRoutine =					ObjCheckFloorDist_DoRoutine	; alias from Sonic 3K (GitHub)
ObjHitFloor2_DoRoutine =				ObjCheckFloorDist2_DoRoutine	; alias from Sonic 3K (GitHub)
ObjHitCeiling_DoRoutine =				ObjCheckCeilingDist_DoRoutine	; alias from Sonic 3K (GitHub)
ObjHitWall_DoRoutine =					ObjCheckRightWallDist_DoRoutine	; alias from Sonic 3K (GitHub)
ObjHitWall2_DoRoutine =					ObjCheckLeftWallDist_DoRoutine	; alias from Sonic 3K (GitHub)
SolidObject =						SolidObjectFull			; alias from Sonic 1/2 (Hivebrain/GitHub)
SolidObject_Always =					SolidObjectFull2		; alias from Sonic 2 (GitHub)
CollectRing =						GiveRing			; alias from Sonic 1/2 (Hivebrain/GitHub)
ReactToItem =						TouchResponse			; alias from Sonic 1 (GitHub)
HurtSonic =						HurtCharacter			; alias from Sonic 1 (Hivebrain/GitHub)
KillSonic =						Kill_Character			; alias from Sonic 1 (Hivebrain/GitHub)
Lamp_StoreInfo =					Save_StarPost_Settings		; alias from Sonic 1 (GitHub)
Lamp_LoadInfo =						Load_StarPost_Settings		; alias from Sonic 1 (GitHub)

; ---------------------------------------------------------------------------
; RAM constants
; ---------------------------------------------------------------------------

; RAM variables
v_ram_start =						RAM_start			; alias from Sonic 1 (GitHub)

; object variables
v_player =						Player_1			; alias from Sonic 1 (GitHub)
MainCharacter =						Player_1			; alias from Sonic 2 (GitHub)

; scroll variables
v_hscrolltablebuffer =					H_scroll_buffer			; alias from Sonic 1 (GitHub)
Horiz_Scroll_Buf =					H_scroll_buffer			; alias from Sonic 2 (GitHub)
v_hscrolltablebuffer_end =				H_scroll_buffer_end		; alias from Sonic 1 (GitHub)
HScroll_table =						H_scroll_table			; alias from Sonic 3K (GitHub)

; table variables
v_tracksonic =						Pos_table			; alias from Sonic 1 (GitHub)

; DMA variables
VDP_Command_Buffer =					DMA_queue			; alias from Sonic 2 (GitHub)
VDP_Command_Buffer_Slot =				DMA_queue_slot			; alias from Sonic 2 (GitHub)

; camera variables
v_screenposx =						Camera_X_pos			; alias from Sonic 1 (GitHub)
v_screenposy =						Camera_Y_pos			; alias from Sonic 1 (GitHub)
v_limitbtm1 =						Camera_target_max_Y_pos		; alias from Sonic 1 (GitHub)
v_limitbtm2 =						Camera_max_Y_pos		; alias from Sonic 1 (GitHub)
f_bgscrollvert =					Camera_max_Y_pos_changing	; alias from Sonic 1 (GitHub)
v_trackpos =						Pos_table_index			; alias from Sonic 1 (GitHub)
v_trackbyte =						Pos_table_index+1		; alias from Sonic 1 (GitHub)
v_lookshift =						Distance_from_top		; alias from Sonic 1 (GitHub)
Screen_shake_flag =					Screen_shaking_flag		; alias from Sonic 3K (GitHub)
Screen_shake_offset =					Screen_shaking_offset		; alias from Sonic 3K (GitHub)
Screen_shake_last_offset =				Screen_shaking_last_offset	; alias from Sonic 3K (GitHub)

; misc variables
v_gamemode =						Game_mode			; alias from Sonic 1 (GitHub)
SonicControl =						Ctrl_1_logical			; alias from Sonic 1 (Vladikcomper)
v_jpadhold2 =						Ctrl_1_held_logical		; alias from Sonic 1 (GitHub)
v_jpadpress2 =						Ctrl_1_pressed_logical		; alias from Sonic 1 (GitHub)
Joypad =						Ctrl_1				; alias from Sonic 1 (Vladikcomper)
v_jpadhold1 =						Ctrl_1_held			; alias from Sonic 1 (GitHub)
v_jpadpress1 =						Ctrl_1_pressed			; alias from Sonic 1 (GitHub)
v_jpad2hold1 =						Ctrl_2_held			; alias from Sonic 1 (GitHub)
v_jpad2press1 =						Ctrl_2_pressed			; alias from Sonic 1 (GitHub)
Ctrl_1_Logical =					Ctrl_1_logical			; alias from Sonic 2 (GitHub)
Ctrl_1_Held_Logical =					Ctrl_1_held_logical		; alias from Sonic 2 (GitHub)
Ctrl_1_Press_Logical =					Ctrl_1_pressed_logical		; alias from Sonic 2 (GitHub)
Ctrl_2_Logical =					Ctrl_2_logical			; alias from Sonic 2 (GitHub)
Ctrl_2_Held_Logical =					Ctrl_2_held_logical		; alias from Sonic 2 (GitHub)
Ctrl_2_Press_Logical =					Ctrl_2_pressed_logical		; alias from Sonic 2 (GitHub)
Ctrl_1_hold =						Ctrl_1_held			; alias from Sonic 2 (GitHub)
Ctrl_1_Held =						Ctrl_1_held			; alias from Sonic 2 (GitHub)
Ctrl_1_press =						Ctrl_1_pressed			; alias from Sonic 2 (GitHub)
Ctrl_1_Press =						Ctrl_1_pressed			; alias from Sonic 2 (GitHub)
Ctrl_2_hold =						Ctrl_2_held			; alias from Sonic 2 (GitHub)
Ctrl_2_Held =						Ctrl_2_held			; alias from Sonic 2 (GitHub)
Ctrl_2_press =						Ctrl_2_pressed			; alias from Sonic 2 (GitHub)
Ctrl_2_Press =						Ctrl_2_pressed			; alias from Sonic 2 (GitHub)
v_vdp_buffer1 =						VDP_reg_1_command		; alias from Sonic 1 (GitHub)
VDP_Reg1_val =						VDP_reg_1_command		; alias from Sonic 2 (GitHub)
v_demolength =						Demo_timer			; alias from Sonic 1 (GitHub)
Demo_Time_left =					Demo_timer			; alias from Sonic 2 (GitHub)
v_scrposy_dup =						V_scroll_value			; alias from Sonic 1 (GitHub)
v_scrposy_vdp =						V_scroll_value_FG		; alias from Sonic 1 (GitHub)
v_bgscrposy_vdp =					V_scroll_value_BG		; alias from Sonic 1 (GitHub)
Vscroll_Factor =					V_scroll_value			; alias from Sonic 2 (GitHub)
Vscroll_Factor_FG =					V_scroll_value_FG		; alias from Sonic 2 (GitHub)
Vscroll_Factor_BG =					V_scroll_value_BG		; alias from Sonic 2 (GitHub)
v_scrposx_dup =						H_scroll_value			; alias from Sonic 1 (GitHub)
v_scrposx_vdp =						H_scroll_value_FG		; alias from Sonic 1 (GitHub)
v_bgscrposx_vdp =					H_scroll_value_BG		; alias from Sonic 1 (GitHub)
v_hbla_hreg =						H_int_counter_command		; alias from Sonic 1 (GitHub)
v_hbla_line =						H_int_counter			; alias from Sonic 1 (GitHub)
Hint_counter_reserve =					H_int_counter_command		; alias from Sonic 2 (GitHub)
v_random =						RNG_seed			; alias from Sonic 1 (GitHub)
v_pfade_start =						Palette_fade_index		; alias from Sonic 1 (GitHub)
v_pfade_size =						Palette_fade_count		; alias from Sonic 1 (GitHub)

; lag variables
f_hbla_pal =						H_int_flag			; alias from Sonic 1 (GitHub)
Hint_flag =						H_int_flag			; alias from Sonic 2 (GitHub)
f_doupdatesinhblank =					Do_Updates_in_H_int		; alias from Sonic 1 (GitHub)
f_lockctrl =						Ctrl_1_locked			; alias from Sonic 1 (GitHub)
v_framecount =						Level_frame_counter		; alias from Sonic 1 (GitHub)
v_framebyte =						Level_frame_counter+1		; alias from Sonic 1 (GitHub)
f_pause =						Game_paused			; alias from Sonic 1 (GitHub)
f_restart =						Restart_level_flag		; alias from Sonic 1 (GitHub)
v_spritecount =						Sprites_drawn			; alias from Sonic 1 (GitHub)
v_sonspeedmax =						Max_speed			; alias from Sonic 1 (GitHub)
Sonic_top_speed =					Max_speed			; alias from Sonic 2 (GitHub)
v_sonspeedacc =						Acceleration			; alias from Sonic 1 (GitHub)
Sonic_acceleration =					Acceleration			; alias from Sonic 2 (GitHub)
v_sonspeeddec =						Deceleration			; alias from Sonic 1 (GitHub)
Sonic_deceleration =					Deceleration			; alias from Sonic 2 (GitHub)
v_sonframenum =						Player_prev_frame		; alias from Sonic 1 (GitHub)
Sonic_LastLoadedDPLC =					Player_prev_frame		; alias from Sonic 2 (GitHub)
f_lockscreen =						Boss_flag

; water variables
Water_Level_1 =						Water_level			; alias from Sonic 2 (GitHub)
Water_Level_2 =						Mean_water_level		; alias from Sonic 2 (GitHub)
Water_Level_3 =						Target_water_level		; alias from Sonic 2 (GitHub)
Water_on =						Water_speed			; alias from Sonic 2 (GitHub)
Water_move =						Water_full_screen_flag		; alias from Sonic 2 (GitHub)
Water_fullscreen_flag =					Water_full_screen_flag		; alias from Sonic 2 (GitHub)

; water variables
v_pal_water_dup =					Target_water_palette		; alias from Sonic 1 (GitHub)
v_pal_water =						Water_palette			; alias from Sonic 1 (GitHub)
v_pal_dry =						Normal_palette			; alias from Sonic 1 (GitHub)
v_pal_dry_dup =						Target_palette			; alias from Sonic 1 (GitHub)
v_palette_water_fading =				Target_water_palette		; alias from Sonic 1 (GitHub)
v_palette_water =					Water_palette			; alias from Sonic 1 (GitHub)
v_palette =						Normal_palette			; alias from Sonic 1 (GitHub)
v_palette_fading =					Target_palette			; alias from Sonic 1 (GitHub)

; main variables
v_vbla_count =						V_int_run_count			; alias from Sonic 1 (GitHub)
v_vbla_word =						V_int_run_count+2		; alias from Sonic 1 (GitHub)
v_vbla_byte =						V_int_run_count+3		; alias from Sonic 1 (GitHub)
Vint_runcount =						V_int_run_count			; alias from Sonic 2 (GitHub)
v_zone =						Current_zone			; alias from Sonic 1 (GitHub)
v_act =							Current_act			; alias from Sonic 1 (GitHub)
Last_star_pole_hit =					Last_star_post_hit		; alias from Sonic 2 (GitHub)
f_timeover =						Time_over_flag			; alias from Sonic 1 (GitHub)
v_score =						Score				; alias from Sonic 1 (GitHub)
f_ringcount =						Update_HUD_ring_count		; alias from Sonic 1 (GitHub)
f_timecount =						Update_HUD_timer		; alias from Sonic 1 (GitHub)
f_scorecount =						Update_HUD_score		; alias from Sonic 1 (GitHub)
v_rings =						Ring_count			; alias from Sonic 1 (GitHub)
v_ringbyte =						Ring_count+1			; alias from Sonic 1 (GitHub)
v_time =						Timer				; alias from Sonic 1 (GitHub)
v_timemin =						Timer_minute			; alias from Sonic 1 (GitHub)
v_timesec =						Timer_second			; alias from Sonic 1 (GitHub)
v_timecent =						Timer_frame			; alias from Sonic 1 (GitHub)
