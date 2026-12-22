extends Node3D
class_name Policial

## O policial da patrulha: spawna longe, corre atras do Levi, e se
## encostar apreende metade da grana e zera o Calor. Corre menos que
## o Levi: fugir correndo e sempre possivel (cat-and-mouse).

const VELOCIDADE := 2.4
const DISTANCIA_SPAWN := 26.0
const DISTANCIA_APREENSAO := 1.7
const HESITACAO_DA_FACCAO := 0.6
const MULTA_COM_A_FACCAO := 0.25

static var orgao := "NPD"
static var patente := "Recruta"
static var funcao := "Patrulha"

static func pode_usar_arma(arma: String, acao: String) -> bool:
	return ArsenalDaCidade.pode_usar({
		"grupo": "policia",
		"arma": arma,
		"acao": acao,
		"orgao": orgao,
		"patente": patente,
		"funcao": funcao,
	})

static func definir_poste(novo_orgao: String, nova_patente: String, nova_funcao: String) -> bool:
	if not ArsenalDaCidade.PATENTES.has(novo_orgao):
		return false
	if not ArsenalDaCidade.PATENTES[novo_orgao].has(nova_patente):
		return false
	if not nova_funcao in ["Patrulha", "Tática", "SWAT"]:
		return false
	orgao = novo_orgao
	patente = nova_patente
	funcao = nova_funcao
	return true

static func velocidade_efetiva() -> float:
	var velocidade := VELOCIDADE
	if Comendador.cidade_sabidamente_dele:
		velocidade = VELOCIDADE * HESITACAO_DA_FACCAO
	elif CachorroDoQuintal.adotada:
		velocidade = VELOCIDADE * CachorroDoQuintal.FATOR_MEDO_DO_LATIDO
	return velocidade * BoneAbaReta.fator_reconhecimento()

static func multa_efetiva() -> float:
	if Comendador.cidade_sabidamente_dele:
		return MULTA_COM_A_FACCAO
	return Calor.MULTA_APREENSAO * CarteiraFalsa.fator_zefa()

static func novo(pai: Node) -> Policial:
	var player := pai.get_tree().get_first_node_in_group("Player")
	if player == null:
		return null
	var p := Policial.new()
	var origem: Vector3 = player.global_position
	origem += Vector3(DISTANCIA_SPAWN, 0.0, DISTANCIA_SPAWN * 0.4)
	origem.y = 0.9
	p.global_position = origem
	pai.get_tree().current_scene.add_child(p)
	return p

func _ready() -> void:
	var corpo := MeshInstance3D.new()
	var capsula := CapsuleMesh.new()
	capsula.radius = 0.35
	capsula.height = 1.7
	corpo.mesh = capsula
	corpo.position.y = 0.85
	add_child(corpo)

	var giroflex := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(0.5, 0.18, 0.25)
	giroflex.mesh = caixa
	giroflex.position.y = 1.9
	giroflex.name = "Giroflex"
	var material := StandardMaterial3D.new()
	material.emission_enabled = true
	material.emission = Color(0.1, 0.3, 1.0)
	giroflex.material_override = material
	add_child(giroflex)

func _process(delta: float) -> void:
	var player := get_tree().get_first_node_in_group("Player")
	if player == null:
		return
	_piscar_giroflex(delta)
	var direcao: Vector3 = player.global_position - global_position
	direcao.y = 0.0
	if direcao.length() <= DISTANCIA_APREENSAO:
		_apreender()
		return
	global_position += direcao.normalized() * velocidade_efetiva() * delta

var _t := 0.0

func _piscar_giroflex(delta: float) -> void:
	_t += delta
	var giroflex := get_node_or_null("Giroflex")
	if giroflex:
		var material: StandardMaterial3D = giroflex.material_override
		material.emission = Color(0.1, 0.3, 1.0) if int(_t * 4.0) % 2 == 0 else Color(1.0, 0.15, 0.1)

func _apreender() -> void:
	if Calor.nivel >= 90.0:
		var player := get_tree().get_first_node_in_group("Player")
		if player != null and player is Node3D:
			Calor.zerar()
			Prisao.prender(player)
			queue_free()
			return
	var perda := Grana.grana - int(Grana.grana * (1.0 - multa_efetiva()))
	Grana.grana = int(Grana.grana * (1.0 - multa_efetiva()))
	SeguroDoSet.indenizar(perda)
	Calor.zerar()
	var aviso := Label.new()
	if Comendador.cidade_sabidamente_dele:
		aviso.text = "A POLICIA DEU UMA ZEFA E LEVOU POUCO.\nTodo mundo sabe de quem e a cidade agora."
	else:
		aviso.text = "A POLICIA APREENDEU METADE DA GRANA!\nFoi o preco de vender no olho da rua."
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.add_theme_font_size_override("font_size", 28)
	var hud := CanvasLayer.new()
	hud.layer = 60
	hud.add_child(aviso)
	get_tree().current_scene.add_child(hud)
	var timer := get_tree().create_timer(3.5)
	await timer.timeout
	hud.queue_free()
	queue_free()
