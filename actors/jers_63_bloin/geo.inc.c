#include "src/game/envfx_snow.h"

const GeoLayout blue_coin_geo[] = {
	GEO_NODE_START(),
		GEO_OPEN_NODE(),
	GEO_SHADOW(1, 128, 80),
	GEO_ASM(0, geo_rotate_coin),
	GEO_ROTATION_NODE(0, 0, 0, 0)
	GEO_OPEN_NODE(),
		GEO_DISPLAY_LIST(LAYER_OPAQUE, jers_63_bloin_DL_mesh_layer_1),
	GEO_CLOSE_NODE(),
	GEO_NODE_START(),
	GEO_OPEN_NODE(),
		GEO_OPEN_NODE(),
			GEO_SCALE(LAYER_OPAQUE, 65536),
			GEO_OPEN_NODE(),
				GEO_ASM(0, geo_rotate_coin),
			GEO_CLOSE_NODE(),
		GEO_CLOSE_NODE(),
	GEO_CLOSE_NODE(),
	GEO_END(),
};

const GeoLayout blue_coin_no_shadow_geo[] = {
	GEO_NODE_START(),
		GEO_OPEN_NODE(),
	GEO_ASM(0, geo_rotate_coin),
	GEO_ROTATION_NODE(0, 0, 0, 0)
	GEO_OPEN_NODE(),
		GEO_DISPLAY_LIST(LAYER_OPAQUE, jers_63_bloin_DL_mesh_layer_1),
	GEO_CLOSE_NODE(),
	GEO_NODE_START(),
	GEO_OPEN_NODE(),
		GEO_OPEN_NODE(),
			GEO_SCALE(LAYER_OPAQUE, 65536),
			GEO_OPEN_NODE(),
				GEO_ASM(0, geo_rotate_coin),
			GEO_CLOSE_NODE(),
		GEO_CLOSE_NODE(),
	GEO_CLOSE_NODE(),
	GEO_END(),
};

