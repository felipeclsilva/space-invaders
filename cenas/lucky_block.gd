extends StaticBody2D

signal coletado(tipo: String)

const EFEITOS = [
	"tiro_rapido",
	"imortalidade",
	"lento",
	"controles_invertidos"
]

var ja_foi_acertado := false

func acertado():
	if ja_foi_acertado:
		return

	ja_foi_acertado = true
	$CollisionShape2D.set_deferred("disabled", true)
	$TimerExpirar.stop()

	coletado.emit(EFEITOS.pick_random())
	$AudioColetado.play()

	await $AudioColetado.finished
	queue_free()

func _on_timer_expirar_timeout():
	queue_free()
