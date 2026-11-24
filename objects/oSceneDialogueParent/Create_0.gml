// Inherit the parent event
event_inherited();

FILE_DIAG = "SCENE_HQ1";

function fetch_diag(key) {
	return global.Interface.Dialogue.get_diag(FILE_DIAG, key);	
}