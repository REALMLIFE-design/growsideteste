class_name PainelDeMensagensDaEsquina
extends RefCounted

## Fatia 3945: Painel de Mensagens da Esquina, O painel de mensagens da esquina exibia os recados da banca..

const PRECO_MENSAGENS_3945 := 9608
const GORJETA_MENSAGENS_3945 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MENSAGENS_3945)
	comprada = true

static func gorjeta_mensagens_3945() -> int:
	return GORJETA_MENSAGENS_3945 if comprada else 0
