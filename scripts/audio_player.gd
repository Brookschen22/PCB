extends Node2D

var music_state: MusicState
var music_volume = 100
var sound_effect_volume = 100
signal play_music(music_state: MusicState)


enum MusicState{
	MAINMENU,
	STAGE1,
	LETTY,
	STAGE2,
	CHEN,
	STAGE3,
	ALICE,
	STAGE4,
	BAND,
	STAGE5,
	YOUMU,
	STAGE6,
	YUYUKO,
	END
}



func set_music_volume(volume):
	music_volume = volume
	volume /= 100
	var bus_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_linear(bus_index, volume)

func set_sound_effect_volume(volume):
	sound_effect_volume = volume
	volume /= 100
	var bus_index = AudioServer.get_bus_index("Sound Effect")
	AudioServer.set_bus_volume_linear(bus_index, volume)
