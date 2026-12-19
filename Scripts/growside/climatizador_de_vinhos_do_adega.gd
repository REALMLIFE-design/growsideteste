class_name ClimatizadorDeVinhosDoAdega
extends RefCounted

## Fatia 3876: Climatizador de Vinhos da Adega, O climatizador de vinhos da adega mantinha a temperatura ideal..

const PRECO_VINHOS_3876 := 9539
const GORJETA_VINHOS_3876 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHOS_3876)
	comprada = true

static func gorjeta_vinhos_3876() -> int:
	return GORJETA_VINHOS_3876 if comprada else 0
