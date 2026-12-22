extends RefCounted
class_name Locale

static func tr_text(pt: String, en: String) -> String:
	if GlobalSettings.language == "en":
		return en
	return pt
