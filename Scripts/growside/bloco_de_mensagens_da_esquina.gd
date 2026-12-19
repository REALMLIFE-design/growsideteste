class_name BlocoDeMensagensDaEsquina
extends RefCounted

## Fatia 3754: Bloco de Mensagens da Esquina, O bloco de mensagens da esquina anotava os recados para a visita..

const PRECO_MENSAGENS := 9417
const GORJETA_MENSAGENS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MENSAGENS)
	comprada = true

static func gorjeta_mensagens() -> int:
	return GORJETA_MENSAGENS if comprada else 0
