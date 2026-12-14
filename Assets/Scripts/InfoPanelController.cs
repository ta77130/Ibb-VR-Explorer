using UnityEngine;
using UnityEngine.UI;
using TMPro;

public class InfoPanelController : MonoBehaviour
{
    public TextMeshProUGUI titleText;
    public TextMeshProUGUI descriptionText;
    public GameObject infoPanel;
    public AudioSource audioSource;

    private bool isPanelOpen = false;

    void Start()
    {
        if (infoPanel != null) infoPanel.SetActive(false);
    }

    public void ShowLocationInfo(string title, string description)
    {
        if (titleText != null) titleText.text = title;
        if (descriptionText != null) descriptionText.text = description;
        if (infoPanel != null) infoPanel.SetActive(true);
        isPanelOpen = true;
    }

    public void HidePanel()
    {
        if (infoPanel != null) infoPanel.SetActive(false);
        isPanelOpen = false;
    }

    public void TogglePanel()
    {
        if (isPanelOpen) HidePanel();
        else if (infoPanel != null) infoPanel.SetActive(true);
    }

    public void PlayAudio(AudioClip clip)
    {
        if (audioSource != null && clip != null)
        {
            audioSource.clip = clip;
            audioSource.Play();
        }
    }
}
