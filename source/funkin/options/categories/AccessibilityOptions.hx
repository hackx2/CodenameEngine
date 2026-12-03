package funkin.options.categories;

import funkin.backend.system.ColorFilterManager;

final class AccessibilityOptions extends TreeMenuScreen {
	var filterOption:ArrayOption;
	var severityOption:NumOption;

	public function new() {
		super('optionsTree.accessibility-name', 'optionsTree.accessibility-desc', 'AccessabilityOptions.');

		add(filterOption = new ArrayOption(getNameID('colorFilter'), getDescID('colorFilter'),
			[for (i in ColorBlindMode.ALL) i],
			[for (i in ColorBlindMode.ALL) i.name()],
			'colorFilterMode', __changeFilter
		));

		add(severityOption = new NumOption(getNameID('colorFilterSeverity'), getDescID('colorFilterSeverity'),
			0, 1, 0.1,
			'colorFilterSeverity', __changeFilter
		));

		__check();
	}

	inline function __check(){
		severityOption.locked = Options.colorFilterMode == ColorBlindMode.NONE;
		filterOption.locked = Options.colorFilterSeverity == 0;
	}

	function __changeFilter(_) {
		__check();
		ColorFilterManager.severity = FlxMath.roundDecimal(FlxMath.bound(Options.colorFilterSeverity, 0, 1), 1);
		ColorFilterManager.mode = ColorBlindMode.fromInt(Options.colorFilterMode);
	}
}