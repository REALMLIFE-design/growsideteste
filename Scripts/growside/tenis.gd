extends RefCounted
class_name TenisNovo

## Tenis Novo: par comprado no Mercado da Brisa. Corrida da rua pede
## pisada: o Nino ganha 20% de velocidade permanente com o tenis no pe.
## Apanhar a corrida fica mais justo — e o comprador mais rapido nao
## substitui o policial: ele ainda corre atras.

const PRECO_TENIS := 200
const FATOR_VELOCIDADE := 1.2

static var no_pe := false

static func comprar() -> bool:
	if no_pe or not Grana.gastar(PRECO_TENIS):
		return false
	no_pe = true
	return true

static func aplicar(player: Node) -> void:
	if not no_pe or player == null:
		return
	player.walk_speed = player.walk_speed * FATOR_VELOCIDADE
	player.run_speed = player.run_speed * FATOR_VELOCIDADE
