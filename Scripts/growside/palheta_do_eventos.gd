class_name PalhetaDoEventos
extends RefCounted

const PRECO_PALHETA := 2035
const GORJETA_PALHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHETA)
	comprada = true

static func gorjeta_palheta() -> int:
	return GORJETA_PALHETA if comprada else 0
