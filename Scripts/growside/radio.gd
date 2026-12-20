extends Node
class_name RadioDoNino

## A radio do Levi D Scott. Duas estacoes + desligado:
## - RADIO BRISA FM: lo-fi sintetizado em tempo real pelo proprio jogo
##   (acordes suaves + estalinho de vinil). Zero direito autoral, zero peso.
## - SUA PLAYLIST: o jogador joga os proprios MP3/OGG/WAV em user://music
##   e o jogo toca offline, sem streaming e sem internet.
## Spotify/YouTube Music nao podem embutir (termos deles proibem playback
## dentro de outro app) — por isso a pasta propria.

enum Estacao { DESLIGADO, BRISA_FM, SUA_PLAYLIST }

const PASTA_PLAYLIST := "user://music"
const EXTENSOES := [".mp3", ".ogg", ".wav"]
const NOMES_ESTACAO := {
    Estacao.DESLIGADO: "RADIO DESLIGADA",
    Estacao.BRISA_FM: "RADIO BRISA FM (ao vivo, sem copyright)",
    Estacao.SUA_PLAYLIST: "SUA PLAYLIST",
}

var _estacao: int = Estacao.DESLIGADO
static var tocando := false
var _player: AudioStreamPlayer
var _faixas: Array[String] = []
var _faixa_atual := -1
var _hud: CanvasLayer
var _rotulo: Label
var _botao_estacao: Button
var _botao_play: Button
var _botao_proxima: Button

func _ready() -> void:
    _player = AudioStreamPlayer.new()
    _player.volume_db = -8.0
    _player.finished.connect(_proxima_faixa)
    add_child(_player)
    _montar_hud()
    _atualizar_rotulo()

func _montar_hud() -> void:
    _hud = CanvasLayer.new()
    _hud.layer = 44
    add_child(_hud)
    var painel := VBoxContainer.new()
    painel.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
    painel.offset_left = -330.0
    painel.offset_right = -20.0
    painel.offset_top = -190.0
    painel.offset_bottom = -20.0
    painel.alignment = BoxContainer.ALIGNMENT_END
    _hud.add_child(painel)

    _rotulo = Label.new()
    _rotulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    _rotulo.add_theme_font_size_override("font_size", 18)
    painel.add_child(_rotulo)

    var fileira := HBoxContainer.new()
    fileira.alignment = BoxContainer.ALIGNMENT_END
    fileira.add_theme_constant_override("separation", 10)
    painel.add_child(fileira)

    _botao_estacao = Button.new()
    _botao_estacao.text = "ESTACAO"
    _botao_estacao.add_theme_font_size_override("font_size", 20)
    _botao_estacao.pressed.connect(_trocar_estacao)
    fileira.add_child(_botao_estacao)

    _botao_play = Button.new()
    _botao_play.text = "PLAY"
    _botao_play.add_theme_font_size_override("font_size", 20)
    _botao_play.pressed.connect(_alternar_play)
    fileira.add_child(_botao_play)

    _botao_proxima = Button.new()
    _botao_proxima.text = ">>"
    _botao_proxima.add_theme_font_size_override("font_size", 20)
    _botao_proxima.pressed.connect(_proxima_faixa)
    fileira.add_child(_botao_proxima)

func _trocar_estacao() -> void:
    _parar()
    _estacao = (_estacao + 1) % 3
    if _estacao == Estacao.DESLIGADO:
        _atualizar_rotulo()
        return
    if _estacao == Estacao.SUA_PLAYLIST:
        _escanear_playlist()
        if _faixas.is_empty():
            _rotulo.text = "SUA PLAYLIST (vazia)\nbota MP3/OGG em: %s" % PASTA_PLAYLIST
            DirAccess.make_dir_recursive_absolute(PASTA_PLAYLIST)
            return
        _faixa_atual = -1
    _alternar_play()

func _alternar_play() -> void:
    if _estacao == Estacao.DESLIGADO:
        return
    if _player.playing:
        _player.stop()
        _botao_play.text = "PLAY"
        tocando = false
        return
    if _estacao == Estacao.BRISA_FM and _player.stream == null:
        _player.stream = _gerar_loop_brisa_fm()
    if _estacao == Estacao.SUA_PLAYLIST and (_faixa_atual < 0 or _player.stream == null):
        _proxima_faixa()
        return
    _player.play()
    _botao_play.text = "PAUSA"
    tocando = true
    _atualizar_rotulo()

func _parar() -> void:
    _player.stop()
    _botao_play.text = "PLAY"
    tocando = false

func _proxima_faixa() -> void:
    if _estacao != Estacao.SUA_PLAYLIST or _faixas.is_empty():
        return
    _faixa_atual = (_faixa_atual + 1) % _faixas.size()
    var caminho := PASTA_PLAYLIST + "/" + _faixas[_faixa_atual]
    var stream := _carregar_faixa(caminho)
    if stream == null:
        _faixas.remove_at(_faixa_atual)
        _proxima_faixa()
        return
    _player.stop()
    _player.stream = stream
    _player.play()
    _botao_play.text = "PAUSA"
    tocando = true
    _atualizar_rotulo()

func _escanear_playlist() -> void:
    _faixas.clear()
    DirAccess.make_dir_recursive_absolute(PASTA_PLAYLIST)
    var dir := DirAccess.open(PASTA_PLAYLIST)
    if dir == null:
        return
    dir.list_dir_begin()
    var nome := dir.get_next()
    while nome != "":
        if not dir.current_is_dir():
            for ext in EXTENSOES:
                if nome.to_lower().ends_with(ext):
                    _faixas.append(nome)
                    break
        nome = dir.get_next()
    _faixas.sort()

func _carregar_faixa(caminho: String) -> AudioStream:
    if not FileAccess.file_exists(caminho):
        return null
    var bytes := FileAccess.get_file_as_bytes(caminho)
    if bytes.is_empty():
        return null
    if caminho.to_lower().ends_with(".mp3"):
        var mp3 := AudioStreamMP3.new()
        mp3.data = bytes
        return mp3
    if caminho.to_lower().ends_with(".ogg"):
        var ogg := AudioStreamOggVorbis.new()
        ogg.data = bytes
        return ogg
    if caminho.to_lower().ends_with(".wav"):
        var wav := AudioStreamWAV.new()
        wav.format = AudioStreamWAV.FORMAT_16_BITS
        wav.mix_rate = 44100
        wav.data = bytes
        return wav
    return null

func _gerar_loop_brisa_fm() -> AudioStreamWAV:
    var taxa := 22050
    var dur := 8.0
    var n := int(taxa * dur)
    var acordes := [
        [220.0, 261.63, 329.63],
        [174.61, 220.0, 261.63],
        [261.63, 329.63, 392.0],
        [196.0, 246.94, 293.66],
    ]
    var pcm := PackedByteArray()
    pcm.resize(n * 2)
    for i in n:
        var t := float(i) / taxa
        var seg := int(t / (dur / 4.0))
        var s := 0.0
        for f in acordes[seg % acordes.size()]:
            s += sin(TAU * f * t) * 0.12
        if randf() < 0.001:
            s += randf_range(-0.15, 0.15)
        var v := int(clampf(s, -1.0, 1.0) * 32767.0)
        pcm[i * 2] = v & 0xFF
        pcm[i * 2 + 1] = (v >> 8) & 0xFF
    var wav := AudioStreamWAV.new()
    wav.format = AudioStreamWAV.FORMAT_16_BITS
    wav.mix_rate = taxa
    wav.stereo = false
    wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
    wav.loop_end = n
    wav.data = pcm
    return wav

func _atualizar_rotulo() -> void:
    if _estacao == Estacao.SUA_PLAYLIST and not _faixas.is_empty():
        var faixa := _faixas[_faixa_atual] if _faixa_atual >= 0 else ""
        _rotulo.text = "%s\n%s" % [NOMES_ESTACAO[_estacao], faixa]
        return
    _rotulo.text = NOMES_ESTACAO[_estacao]

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_page_down"):
        _trocar_estacao()
