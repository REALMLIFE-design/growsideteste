class_name PainelDeComunicadosDaEsquina
extends RefCounted

## Fatia 3955: Painel de Comunicados da Esquina, O painel de comunicados da esquina exibia os recados da banca..

const PRECO_COMUNICADOS := 9618
const GORJETA_COMUNICADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMUNICADOS)
	comprada = true

static func gorjeta_comunicados() -> int:
	return GORJETA_COMUNICADOS if comprada else 0
