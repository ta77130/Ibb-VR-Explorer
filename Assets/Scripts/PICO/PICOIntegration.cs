// PICO XR Integration for Ibb VR Explorer
// Target Device: PICO 4 Ultra / PICO Neo 3
// Uses PICO Unity XR SDK - PXR_Manager, PXR_Input, PXR_EyeTracking

using UnityEngine;
using Unity.XR.PICO.TOB;

public class PICOIntegration : MonoBehaviour
{
    void Start()
    {
        Debug.Log("Ibb VR Explorer - Running on PICO 4 Ultra");
        PXR_Plugin.System.UPxr_SetControllerVibration(0.5f, 100);
    }

    void Update()
    {
        // PICO Controller Input - Touch, Trigger, Grip
        if (PXR_Input.GetDown(PXR_Input.Controller.RightController, PXR_Input.Button.Trigger))
        {
            Debug.Log("PICO Trigger Pressed - Teleport in Ibb VR");
        }

        // PICO 6DoF Head Tracking for Ibb Old City exploration
        Vector3 headPos = PXR_Plugin.System.UPxr_GetEyeTrackingData();
        // PICO Spatial Anchor for Ibb landmarks
    }

    public void PICO_HapticFeedback()
    {
        PXR_Plugin.System.UPxr_SetControllerVibration(1.0f, 200);
    }

    public void PICO_EnterIbbOldCity()
    {
        Debug.Log("Entering Ibb Old City - PICO Spatial Mapping Active");
    }
}
