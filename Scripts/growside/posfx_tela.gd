class_name PosFxTela
extends RefCounted

## Fatia 1232: o brilho da vila a noite — vinheta suave e grao de filme
## leve deixavam a rua com cara de cinema e a visita ficava mais tempo
## e a prata rendia.
## Padrao visual (qualidade maxima): pos-processo com toggle — Alta liga
## vinheta + grao, Baixa desliga tudo (mobile-safe).

const PRECO_POST := 2557
const GORJETA_POST := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POST)
	comprada = true

static func gorjeta_post() -> int:
	return GORJETA_POST if comprada else 0

static func vinheta_ativa() -> float:
	return 0.35 if comprada else 0.0

static func grao_ativo() -> float:
	return 0.03 if comprada else 0.0

static func aplicar_no_material(mat: ShaderMaterial) -> void:
	if mat == null:
		return
	mat.set_shader_parameter("vinheta_forca", vinheta_ativa())
	mat.set_shader_parameter("grao_forca", grao_ativo())
