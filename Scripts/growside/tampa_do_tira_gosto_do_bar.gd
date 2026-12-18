class_name TampaDoTiraGostoDoBar
extends RefCounted

## Fatia 3128: a tampa do tira gosto do bar de pires emprestado cobriu o petisco da rodada contra a mosca da noite e a visita que ergueu a tampa do tira gosto achou o salame intacto e cada visita rendia prata

const PRECO_TAMPATIRAGOSTO := 8233
const GORJETA_TAMPATIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPATIRAGOSTO)
	comprada = true

static func gorjeta_tampatiragosto() -> int:
	return GORJETA_TAMPATIRAGOSTO if comprada else 0
