extends RefCounted
class_name CameraDoQuintal

## Camera do quintal: uma camurca velha apontada pro canteiro, gravando
## 24h. Upgrade de R$350 na Loja do celular: com a camera gravando, o
## Vizinho Dedo-Duro pensa duas vezes antes de dedar — o Calor da
## colheita e a chance de denuncia caem pela metade. A estufa continua
## sendo a jogada definitiva: camera espanta, disfarce resolve.

const PRECO_CAMERA := 350
const FATOR_MEDO := 0.5

static var instalada := false

static func comprar() -> bool:
	if instalada:
		return false
	if not Grana.gastar(PRECO_CAMERA):
		return false
	instalada = true
	return true

static func fator_medo() -> float:
	if instalada:
		return FATOR_MEDO
	return 1.0
