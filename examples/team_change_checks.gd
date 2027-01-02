class_name TeamChangeChecks
extends RefCounted
## A change of side applies the new side's class limit.


static func run(test: Node) -> void:
	var crowded: GSPlayerClassManager = test._manager(null, GSPlayerClassRules.new())
	test._teams["sam"] = "red"
	test._teams["tim"] = "red"
	test._teams["uma"] = "blue"
	for key in ["sam", "tim", "uma"]:
		var _s := crowded.force(key, &"sniper")
	test._teams["uma"] = "red"
	crowded.note_team_changed("uma")
	test._check(
		crowded.class_of("uma") != &"sniper"
		and crowded.count_on_team(&"red", &"sniper") == 2,
		"changing to a side whose class is full moves them off it"
	)
