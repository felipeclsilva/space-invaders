extends CharacterBody2D

@export var laser = preload("res://cenas/laser.tscn")

@onready var ptoLaser = $pontoDoLaser
@onready var timer_disparo = $timerDisparo
@onready var animation_player = $AnimationPlayer

const SPEED = 100.0
var pode_disparar = true

const LIMITE_ESQUERDO = 10
const LIMITE_DIREITO = 250

func _physics_process(_delta):
	var direction = Input.get_axis("ui_left", "ui_right")

	if controles_invertidos:
		direction *= -1

	if direction != 0:
		velocity.x = direction * SPEED * multiplicador_velocidade
	else:
		velocity.x = move_toward(
			velocity.x,
			0,
			SPEED * multiplicador_velocidade
		)

	if Input.is_action_just_pressed("shoot") and pode_disparar == true:
		var l = laser.instantiate()
		l.global_position = ptoLaser.global_position
		get_parent().add_child(l)
		pode_disparar = false
		timer_disparo.start(tempo_entre_disparos)
		$AudioShoot.play()

	move_and_slide()
	
	position.x = clamp(position.x, LIMITE_ESQUERDO, LIMITE_DIREITO)

func _on_timer_disparo_timeout():
	pode_disparar = true
	
const DURACAO_EFEITO = 6.0
const TEMPO_NORMAL_DISPARO = 0.4
const TEMPO_RAPIDO_DISPARO = 0.12

var multiplicador_velocidade := 1.0
var controles_invertidos := false
var invencivel := false
var tempo_entre_disparos := TEMPO_NORMAL_DISPARO
var versao_efeito := 0
signal efeito_mudou(tipo: String)

func destruir():
	if invencivel:
		return

	animation_player.play("destruido")
	$AudioDestruido.play()

func eleminado():	
	if !self.is_queued_for_deletion():
		get_tree().change_scene_to_file("res://cenas/gamer_over.tscn")
		#get_parent().remove_child(self)
		#queue_free()

func aplicar_efeito(tipo: String):
	versao_efeito += 1
	var versao_atual = versao_efeito
	_limpar_efeito()

	match tipo:
		"tiro_rapido":
			tempo_entre_disparos = TEMPO_RAPIDO_DISPARO
		"imortalidade":
			invencivel = true
		"lento":
			multiplicador_velocidade = 0.45
		"controles_invertidos":
			controles_invertidos = true
	
	efeito_mudou.emit(tipo)

	await get_tree().create_timer(DURACAO_EFEITO).timeout

	if versao_atual == versao_efeito:
		_limpar_efeito()

func _limpar_efeito():
	multiplicador_velocidade = 1.0
	controles_invertidos = false
	invencivel = false
	tempo_entre_disparos = TEMPO_NORMAL_DISPARO
	efeito_mudou.emit("")
	
