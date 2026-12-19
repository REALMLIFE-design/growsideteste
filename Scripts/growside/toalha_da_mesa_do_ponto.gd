class_name ToalhaDaMesaDoPonto
extends RefCounted

## Fatia 2867: a toalha da mesa do ponto de crochet da dona do ponto cobria a mesinha da espera e a visita que apoiava o caderno na toalha da mesa desenhava o onibus da janela e cada visita rendia prata

const PRECO_TOALHA := 7450
const GORJETA_TOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHA)
	comprada = true

static func gorjeta_toalha() -> int:
	return GORJETA_TOALHA if comprada else 0
