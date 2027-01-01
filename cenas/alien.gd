extends CharacterBody2D

var Missil = preload("res://cenas/missil.tscn")

@onready var time_movimento = $TimerMovimento
@onready var animation_alien = $AnimationPlayer
@onready var spawn_point = $spawnPoint

var origin = 0
var distancia = 30
var passo = 7
var direction = 1

signal alien_eliminado


func _ready():
	time_movimento.start()
	origin = self.position.x


func _on_timer_movimento_timeout():
	self.position.x += direction * passo

	if self.position.x >= origin + distancia or self.position.x <= origin - distancia:
		direction *= -1


func descer():
	self.position.y += 5


func _on_area_contato_body_entered(body):
	if body.is_in_group("blocos"):
		body.destruir()
	
	elif body.is_in_group("tanque"):
		body.destruir()


func explosion():
	animation_alien.play("detonado")
	$AudioKilled.play()


func elimination():
	emit_signal("alien_eliminado", self)
	get_parent().remove_child(self)
	queue_free()


func disparar():
	var missil = Missil.instantiate()
	missil.global_position = spawn_point.global_position
	get_parent().add_child(missil)
	$AudioShoot.play()
