extends Node3D
class_name Prisao

## A Delegacia: a consequencia que faltava. Se o Calor ta no talo (90+)
## e o policial encosta, nao e multa: e conducao. O Levi acorda na
## porta da delegacia, sem a brisa do bolso e com a taxa da "reserva".
## Aprender a soltar o pe do acelerador tambem e gameplay.

const TAXA_RESERVA := 100
const POSICAO_PORTAO := Vector3(-75, 0, -46)

static var prisoes := 0

static func prender(player: Node3D) -> void:
	prisoes += 1
	Grana.grana = maxi(Grana.grana - AdvogadoDoSet.taxa(), 0)
	var brisas_perdidas := Grana.brisa
	if CadeadoDaMochila.instalado:
		# Fatia 121 (Bolsa Costurada): o fundo falso da vo guarda ate 6 brisa.
		Grana.brisa = mini(Grana.brisa, BolsaCosturada.protecao())
		brisas_perdidas -= Grana.brisa
	else:
		Grana.brisa = 0
	player.position = POSICAO_PORTAO
	var aviso := Label.new()
	aviso.text = "CONDUZIDO PRA DELEGACIA!\nTiveram que soltar, mas ficaram com as %d brisa\ne R$ %d de \"despesas de reserva\".\nCalor no talo e policia por perto e cadeia, chefe." % [
		brisas_perdidas, AdvogadoDoSet.taxa()]
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	aviso.add_theme_font_size_override("font_size", 28)
	var hud := CanvasLayer.new()
	hud.layer = 65
	hud.add_child(aviso)
	var raiz := player.get_tree()
	if raiz != null and raiz.current_scene != null:
		raiz.current_scene.add_child(hud)
		var timer := raiz.create_timer(5.0)
		timer.timeout.connect(hud.queue_free)

func _ready() -> void:
	var parede := MeshInstance3D.new()
	var bloco := BoxMesh.new()
	bloco.size = Vector3(10.0, 5.0, 0.8)
	parede.mesh = bloco
	parede.position = Vector3(0, 2.5, -4)
	add_child(parede)

	var totem := Label3D.new()
	totem.text = "DELEGACIA"
	totem.font_size = 120
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 6.5
	add_child(totem)
