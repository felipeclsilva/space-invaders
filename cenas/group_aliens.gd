extends Node

var Alien = preload("res://cenas/alien.tscn")
var Bonus = preload("res://cenas/bonus.tscn")

@onready var timer_disparar = $TimerDisparar

var lista_aliens = []


func _ready():
	$TimerBonus.wait_time = randf_range(15, 20)
	$TimerBonus.start()

	for j in range(4):
		lista_aliens.append([])

		for i in range(8):
			var alien = Alien.instantiate()

			alien.global_position = Vector2(50 + 20 * i, 40 + 20 * j)

			self.add_child(alien)
			lista_aliens[j].append(alien)

			alien.connect(
				"alien_eliminado",
				Callable(self, "eliminar_alien")
			)

			alien.connect(
				"alien_eliminado",
				Callable(get_parent(), "Somar_pontos_alien")
			)


func eliminar_alien(a):
	print("alien eliminado")

	for fila in lista_aliens:
		if a in fila:
			fila.erase(a)
			break

	verificar_vitoria()


func verificar_vitoria():
	for fila in lista_aliens:
		for alien in fila:
			if is_instance_valid(alien) and !alien.is_queued_for_deletion():
				return

	# Nenhum alien restante
	call_deferred("abrir_menu_vitoria")


func abrir_menu_vitoria():
	get_tree().change_scene_to_file("res://cenas/menu_vitoria.tscn")


func _on_timer_descida_timeout() -> void:
	print("descendo")

	for fila in lista_aliens:
		for a in fila:
			if is_instance_valid(a):
				a.descer()


func _on_timer_disparar_timeout():
	var lista_aliens_vivos = []

	for fila in lista_aliens:
		for a in fila:
			if is_instance_valid(a) and !a.is_queued_for_deletion():
				lista_aliens_vivos.append(a)

	if lista_aliens_vivos:
		var indice = int(
			floor(
				randf_range(
					0,
					len(lista_aliens_vivos) - 1
				)
			)
		)

		lista_aliens_vivos[indice].disparar()
		timer_disparar.wait_time = randf_range(2, 5)


func _on_timer_bonus_timeout():
	var bonus = Bonus.instantiate()

	self.add_child(bonus)

	bonus.connect(
		"bonus_eliminado",
		Callable(get_parent(), "somar_bonus")
	)
	
	$TimerBonus.wait_time = randf_range(2.0, 8.0)

func get_limite_inferior() -> float:
	var limite := 0.0

	for fila in lista_aliens:
		for alien in fila:
			if is_instance_valid(alien) and not alien.is_queued_for_deletion():
				limite = maxf(limite, alien.global_position.y + 4.0)

	return limite
