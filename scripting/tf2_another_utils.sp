#include <sourcemod>
#include <sdktools>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION 			"1.0"
#define PLUGIN_VERSION_REVISION	"custom"
#define PLUGIN_VERSION_FULL		PLUGIN_VERSION ... "." ... PLUGIN_VERSION_REVISION

public Plugin myinfo = {
	name = "TF2 Another Utils",
	author = "Sandy",
	description = "Another utility library plugin for Team Fortress 2.",
	version = PLUGIN_VERSION_FULL,
	url = ""
}

Handle g_SDKCallPlayerSetBlastJumpState;
Handle g_SDKCallPlayerDetonateObjectOfType;
Handle g_SDKCallPlayerGetObjectOfType;
Handle g_SDKCallPlayerApplyAbsVelocityImpulse;

Handle g_SDKCallWeaponEnergyGetShotCost;

Handle g_SDKCallEntityWorldSpaceCenter;
Handle g_SDKCallEntityApplyAbsVelocityImpulse;

public APLRes AskPluginLoad2(Handle self, bool late, char[] error, int maxlen) {
	RegPluginLibrary("tf2_another_utils");
	
	CreateNative("TF2Util_SetPlayerBlastJumpState", Native_SetPlayerBlastJumpState);
	CreateNative("TF2Util_GetPlayerObjectOfType", Native_GetPlayerObjectOfType);
	CreateNative("TF2Util_DetonatePlayerObjectOfType", Native_DetonatePlayerObjectOfType);

	CreateNative("TF2Util_GetWeaponEnergyShotCost", Native_GetWeaponEnergyShotCost);
	
	CreateNative("TF2Util_EntityWorldSpaceCenter", Native_EntityWorldSpaceCenter);
	CreateNative("TF2Util_EntityApplyAbsVelocityImpulse", Native_EntityApplyAbsVelocityImpulse);
	
	return APLRes_Success;
}

public void OnPluginStart() {
	GameData gameConf = new GameData("tf2.another_utils");
	if (!gameConf) {
		SetFailState("Failed to load gamedata (tf2.another_utils).");
	}
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Signature, "CTFPlayer::SetBlastJumpState");
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);	// iState
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);	// bPlaySound
	g_SDKCallPlayerSetBlastJumpState = EndPrepSDKCall();
	if (!g_SDKCallPlayerSetBlastJumpState) {
		SetFailState("Failed to set up call to " ... "CTFPlayer::SetBlastJumpState");
	}
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Signature, "CTFPlayer::DetonateObjectOfType");
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	g_SDKCallPlayerDetonateObjectOfType = EndPrepSDKCall();
	if (!g_SDKCallPlayerDetonateObjectOfType) {
		SetFailState("Failed to set up call to " ... "CTFPlayer::DetonateObjectOfType");
	}
 	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Signature, "CTFPlayer::GetObjectOfType");
	PrepSDKCall_SetReturnInfo(SDKType_CBaseEntity, SDKPass_Pointer);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	g_SDKCallPlayerGetObjectOfType = EndPrepSDKCall();
	if (!g_SDKCallPlayerGetObjectOfType) {
		SetFailState("Failed to set up call to " ... "CTFPlayer::GetObjectOfType");
	}
	
	StartPrepSDKCall(SDKCall_Entity);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Virtual, "CTFWeaponBase::Energy_GetShotCost");
	PrepSDKCall_SetReturnInfo(SDKType_Float, SDKPass_Plain);
	g_SDKCallWeaponEnergyGetShotCost = EndPrepSDKCall();
	if (!g_SDKCallWeaponEnergyGetShotCost) {
		SetFailState("Failed to set up call to " ... "CTFWeaponBase::Energy_GetShotCost");
	}
	
	StartPrepSDKCall(SDKCall_Entity);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Virtual, "CBaseEntity::WorldSpaceCenter");
	PrepSDKCall_SetReturnInfo(SDKType_Vector, SDKPass_ByRef);
	g_SDKCallEntityWorldSpaceCenter = EndPrepSDKCall();
	if (!g_SDKCallEntityWorldSpaceCenter) {
		SetFailState("Failed to set up call to " ... "CBaseEntity::WorldSpaceCenter");
	}
	
	StartPrepSDKCall(SDKCall_Entity);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Signature, "CBaseEntity::ApplyAbsVelocityImpulse");
	PrepSDKCall_AddParameter(SDKType_Vector, SDKPass_Pointer);
	g_SDKCallEntityApplyAbsVelocityImpulse = EndPrepSDKCall();
	if (!g_SDKCallEntityApplyAbsVelocityImpulse) {
		SetFailState("Failed to set up call to " ... "CBaseEntity::ApplyAbsVelocityImpulse");
	}
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gameConf, SDKConf_Signature, "CTFPlayer::ApplyAbsVelocityImpulse");
	PrepSDKCall_AddParameter(SDKType_Vector, SDKPass_Pointer);
	g_SDKCallPlayerApplyAbsVelocityImpulse = EndPrepSDKCall();
	if (!g_SDKCallPlayerApplyAbsVelocityImpulse) {
		SetFailState("Failed to set up call to " ... "CTFPlayer::ApplyAbsVelocityImpulse");
	}
	
	delete gameConf;
}

any Native_SetPlayerBlastJumpState(Handle plugin, int nParams) {
	int client = GetNativeInGameClient(1);
	int iState = GetNativeCell(2);
	bool bPlaySound = GetNativeCell(3);
	
	return SDKCall(g_SDKCallPlayerSetBlastJumpState, client, iState, bPlaySound);
}

any Native_GetPlayerObjectOfType(Handle plugin, int nParams) {
	int client = GetNativeInGameClient(1);
	int iType = GetNativeCell(2);
	int iMode = GetNativeCell(3);
	
	return SDKCall(g_SDKCallPlayerGetObjectOfType, client, iType, iMode);
}

any Native_DetonatePlayerObjectOfType(Handle plugin, int nParams) {
	int client = GetNativeInGameClient(1);
	int iType = GetNativeCell(2);
	int iMode = GetNativeCell(3);
	bool bIgnoreSapperState = GetNativeCell(4);
	
	return SDKCall(g_SDKCallPlayerDetonateObjectOfType, client, iType, iMode, bIgnoreSapperState);
}

any Native_GetWeaponEnergyShotCost(Handle plugin, int nParams) {
	int weapon = GetNativeEntity(1);
	return SDKCall(g_SDKCallWeaponEnergyGetShotCost, weapon);
}

any Native_EntityWorldSpaceCenter(Handle plugin, int nParams) {
	int entity = GetNativeEntity(1);
	
	float vecResult[3];
	SDKCall(g_SDKCallEntityWorldSpaceCenter, entity, vecResult);
	SetNativeArray(2, vecResult, sizeof(vecResult));
	return 0;
}

any Native_EntityApplyAbsVelocityImpulse(Handle plugin, int nParams) {
	bool player = GetNativeCell(3);
	
	float impulse[3];
	GetNativeArray(2, impulse, sizeof(impulse));
	
	int entity = -1; 
	if (player) {
		entity = GetNativeInGameClient(1);
		SDKCall(g_SDKCallPlayerApplyAbsVelocityImpulse, entity, impulse);
	} else {
		entity = GetNativeEntity(1);
		SDKCall(g_SDKCallEntityApplyAbsVelocityImpulse, entity, impulse);
	}
	
	return 0;
}

stock int GetNativeInGameClient(int param) {
	int client = GetNativeCell(param);
	if (client < 1 || client > MaxClients) {
		ThrowNativeError(SP_ERROR_NATIVE, "Client index %d is not valid (param %d)", client,
				param);
	} else if (!IsClientInGame(client)) {
		ThrowNativeError(SP_ERROR_NATIVE, "Client index %d is not in game (param %d)", client,
				param);
	}
	return client;
}

stock int GetNativeEntity(int param, bool allowNull = false) {
	int entity = GetNativeCell(param);
	if (entity == INVALID_ENT_REFERENCE) {
		if (allowNull) {
			return INVALID_ENT_REFERENCE;
		}
		ThrowNativeError(SP_ERROR_NATIVE, "Entity is NULL (param %d)", param);
	} else if (!IsValidEntity(entity)) {
		ThrowNativeError(SP_ERROR_NATIVE, "Entity %d is invalid (param %d)", entity, param);
	}
	return entity;
}