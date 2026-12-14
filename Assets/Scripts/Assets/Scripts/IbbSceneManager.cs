using UnityEngine;
using System.Collections.Generic;
public class IbbSceneManager : MonoBehaviour
{
    [System.Serializable]
    public class IbbLocation
    {
        public string name;
        public string description;
        public Vector3 position;
        public string historyInfo;
    }
    public List<IbbLocation> locations = new List<IbbLocation>();
    public VRPlayerController player;
    public int currentLocationIndex = 0;
    void Start()
    {
        SetupIbbLocations();
        Debug.Log("Ibb VR Explorer - Loaded " + locations.Count + " locations");
    }
    void SetupIbbLocations()
    {
        locations.Add(new IbbLocation { name = "Old City of Ibb", description = "Historic old city with traditional tower houses", position = new Vector3(0,0,0), historyInfo = "Ibb is known as the Green City of Yemen." });
        locations.Add(new IbbLocation { name = "Jibla City", description = "Historic city near Ibb, home of Queen Arwa", position = new Vector3(20,0,15), historyInfo = "Jibla was capital of Queen Arwa in 11th century." });
        locations.Add(new IbbLocation { name = "Ibb Terraces", description = "Green agricultural terraces", position = new Vector3(-25,0,20), historyInfo = "Terraces grow coffee and vegetables." });
    }
    public void GoToLocation(int index)
    {
        if (index < 0 || index >= locations.Count) return;
        currentLocationIndex = index;
        player.TeleportTo(locations[index].position);
    }
    public void NextLocation()
    {
        int next = (currentLocationIndex + 1) % locations.Count;
        GoToLocation(next);
    }
}
