#if defined __tf2_another_utils_included
	#endinput
#endif

#define __tf2_another_utils_included

#define TF_PLAYER_ROCKET_JUMPED		(1 << 0)
#define TF_PLAYER_STICKY_JUMPED		(1 << 1)
#define TF_PLAYER_ENEMY_BLASTED_ME	(1 << 2)

/**
 * Set player's blast jump state. state will be automatically reset on player landed on ground.
 * Useful to make player airborne state.
 */
native void TF2Util_SetPlayerBlastJumpState(int client, int iState, bool bPlaySound);

/**
 * Get player's object by given type and mode.
 */
native int TF2Util_GetPlayerObjectOfType(int client, int iType, int iMode);

/**
 * Detonate player's given object.
 */
native void TF2Util_DetonatePlayerObjectOfType(int client, int iType, int Mode, bool bIgnoreSapperState);

/**
 * Get weapon's energy shot cost.
 */
native float TF2Util_GetWeaponEnergyShotCost(int weapon);

/**
 * Returns the entity's world space center.
 */
native void TF2Util_EntityWorldSpaceCenter(int entity, float result[3]);

/**
 * Apply absolute velocity impulse to given entity. 
 * 
 * @param entity   Entity index to apply AbsVelocity Impulse.
 * @param impulse  Impulse vector.
 * @param player   Use CTFPlayer::ApplyAbsVelocityImpulse. It check parachute and aiming state.
 * @error Entity is not valid or not a valid client if player parameter is true.
 */
native void TF2Util_EntityApplyAbsVelocityImpulse(int entity, const float impluse[3], bool player = false);

public SharedPlugin __pl_tf2_another_utils = {
	name = "tf2_another_utils",
	file = "tf2_another_utils.smx",
#if defined REQUIRE_PLUGIN
	required = 1,
#else
	required = 0,
#endif
};
