extends SceneTree

func _initialize() -> void:
	var runner := TestsRunner.new()
	var report := runner.run_all()
	for item in report.get("results", []):
		var ok := bool(item.get("ok", false))
		if ok:
			print("PASS :: %s" % String(item.get("name", "")))
		else:
			push_error("FAIL :: %s | expected=%s actual=%s" % [
				String(item.get("name", "")),
				String(item.get("expected", "")),
				String(item.get("actual", ""))
			])
	quit(0 if bool(report.get("ok", false)) else 1)
