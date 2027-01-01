extends Node

const LuckyBlock = preload("res://cenas/lucky_block.tscn")

const ICONES_EFEITO = {
	"tiro_rapido": preload("res://Sprites/statusTiroRapido.png"),
	"imortalidade": preload("res://Sprites/statusResistencia.png"),
	"lento": preload("res://Sprites/statusLento.png"),
	"controles_invertidos": preload("res://Sprites/statusInverter.png")
}

const X_MIN := 12.0
const X_MAX := 242.0
const Y_MIN := 130.0
const Y_MAX := 200.0

var pontos = 0
var lucky_block_ativo: Node2D

@onready var label_pontos = $VBoxContainer/LabelPontos
@onready var jogador = $Jogador
@onready var icone_efeito: TextureRect = $CamadaHUD/IconeEfeito

func _ready():
	jogador.efeito_mudou.connect(_atualizar_icone_efeito)
	_atualizar_icone_efeito("")
	
func _atualizar_icone_efeito(tipo: String):
	var textura = ICONES_EFEITO.get(tipo)

	icone_efeito.texture = textura
	icone_efeito.visible = textura != null

func Somar_pontos_alien(_a):
	pontos += 100
	label_pontos.text = str(pontos)

func somar_bonus():
	pontos += 500
	label_pontos.text = str(pontos)

func _on_timer_lucky_block_timeout():
	if is_instance_valid(lucky_block_ativo):
		return

	var y_minimo = maxf(
		Y_MIN,
		$GroupAliens.get_limite_inferior() + 18.0
	)

	if y_minimo > Y_MAX:
		return

	lucky_block_ativo = LuckyBlock.instantiate()
	lucky_block_ativo.global_position = Vector2(
		randf_range(X_MIN, X_MAX),
		randf_range(y_minimo, Y_MAX)
	)

	add_child(lucky_block_ativo)
	lucky_block_ativo.coletado.connect(_on_lucky_block_coletado)

func _on_lucky_block_coletado(tipo: String):
	jogador.aplicar_efeito(tipo)
	lucky_block_ativo = null
