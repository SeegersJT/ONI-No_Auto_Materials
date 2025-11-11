using HarmonyLib;
using UnityEngine;
using KMod;

namespace NoAutoMaterials
{
    public class ModInit : UserMod2
    {
        public override void OnLoad(Harmony harmony)
        {
            base.OnLoad(harmony);
            harmony.PatchAll();
            Debug.Log("[NoAutoMaterials] Loaded successfully");
        }
    }

    [HarmonyPatch(typeof(Reconstructable), "RequestReconstruct")]
    public static class PreventAutoMaterialChange
    {
        static bool Prefix()
        {
            Debug.Log("[NoAutoMaterials] Prevented automatic material change");
            return false; // skip the original
        }
    }
}
