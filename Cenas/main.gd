extends Node

var cena_carrosEsquerda = preload("res://Cenas/carros.tscn")
var cena_carrosDireita = preload("res://Cenas/carros_direita.tscn")
var pistas_esquerda_y = [104, 160, 216, 272, 324]
var pistas_direita_y = [384, 438, 488, 544, 600]
var scoreP = 0
var scoreS = 0
var timer = 136

func _ready() -> void:
	$HUD/ScorePikachu.text = str(scoreP)
	$HUD/ScoreSquirtle.text = str(scoreS)
	$HUD/Mensagem.text = " "
	$HUD/MensagemVencedor.text = " "
	$HUD/Button.hide()
	$AudioTema.play()
	$HUD/Tempo.text = str(timer)

func _on_player_pontua() -> void:
	if scoreP <= 10:
		scoreP += 1
		$HUD/ScorePikachu.text = str(scoreP)
		$AudioPonto.play()
	if scoreP == 10:
		$HUD/MensagemVencedor.text = "Parabens Squirtle voce venceu" 
		$HUD/Button.show()
		$TimerCarrosLentos.stop()
		$TimerCarrosRapidos.stop()
		$AudioTema.stop()
		$AudioVitoria.play()
		$Player.speed = 0;
		$Player2.speed = 0;

func _on_hud_reinicia() -> void:
	get_tree().reload_current_scene()


func _on_player_2_pontua_1() -> void:
	if scoreS <= 10:
		scoreS += 1
		$HUD/ScoreSquirtle.text = str(scoreS)
		$AudioPonto.play()
	if scoreS == 10:
		$HUD/MensagemVencedor.text = "Parabens Squirtle voce venceu" 
		$HUD/Button.show()
		$TimerCarrosLentos.stop()
		$TimerCarrosRapidos.stop()
		$AudioTema.stop()
		$AudioVitoria.play()
		$Player.speed = 0;
		$Player2.speed = 0;


func _on_timer_timeout() -> void:
	timer -= 1
	$HUD/Tempo.text = str(timer)
	if timer == 0:
		$HUD/Mensagem.text = "O tempo acabou"
		if scoreP > scoreS:
			$HUD/MensagemVencedor.text = "Parabens Pikachu voce venceu"
			$HUD/Button.show()
			$TimerCarrosLentos.stop()
			$TimerCarrosRapidos.stop()
			$Timer.stop()
			$AudioTema.stop()
			$AudioVitoria.play()
			$Player.speed = 0;
			$Player2.speed = 0;
		elif scoreP < scoreS:
			$HUD/MensagemVencedor.text = "Parabens Squirtle voce venceu"
			$HUD/Button.show()
			$TimerCarrosLentos.stop()
			$TimerCarrosRapidos.stop()
			$Timer.stop()
			$AudioTema.stop()
			$AudioVitoria.play()
			$Player.speed = 0;
			$Player2.speed = 0;
		else:
			$HUD/MensagemVencedor.text = "Empate"
			$HUD/Button.show()
			$TimerCarrosLentos.stop()
			$TimerCarrosRapidos.stop()
			$Timer.stop()
			$AudioTema.stop()
			$Player.speed = 0;
			$Player2.speed = 0;


func _on_timer_carros_direita_timeout() -> void:
	var carro = cena_carrosDireita.instantiate()
	add_child(carro)
	var pista_y = pistas_esquerda_y[randi_range(0, pistas_esquerda_y.size()-1)]
	carro.position = Vector2(1290, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(-450, -500), 0))
	carro.set_linear_damp(0)


func _on_timer_carros_esquerda_timeout() -> void:
	var carro = cena_carrosEsquerda.instantiate()
	add_child(carro)
	var pista_y = pistas_direita_y[randi_range(0, pistas_direita_y.size()-1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(450, 500), 0))
	carro.set_linear_damp(0)
