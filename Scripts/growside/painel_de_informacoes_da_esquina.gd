class_name PainelDeInformacoesDaEsquina
extends RefCounted

## Fatia 3965: Painel de Informacoes da Esquina, O painel de informacoes da esquina exibia os recados da banca..

const PRECO_INFORMACOES_PAINEL := 9628
const GORJETA_INFORMACOES_PAINEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_INFORMACOES_PAINEL)
	comprada = true

static func gorjeta_informacoes_painel() -> int:
	return GORJETA_INFORMACOES_PAINEL if comprada else 0
