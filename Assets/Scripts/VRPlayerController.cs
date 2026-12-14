using UnityEngine;
using UnityEngine.XR.Interaction.Toolkit;

public class VRPlayerController : MonoBehaviour
{
    public float moveSpeed = 2.5f;
    public float turnSpeed = 60f;
    public XRRig xrRig;
    public ActionBasedController leftController;
    public ActionBasedController rightController;

    private CharacterController characterController;

    void Start()
    {
        characterController = GetComponent<CharacterController>();
        if (xrRig == null) xrRig = GetComponentInChildren<XRRig>();
        Debug.Log("Ibb VR Explorer - Player Started");
    }

    void Update()
    {
        HandleMovement();
        HandleTurning();
    }

    void HandleMovement()
    {
        Vector2 input = leftController.selectAction.action.ReadValue<Vector2>();
        Vector3 forward = xrRig.transform.forward;
        forward.y = 0;
        forward.Normalize();
        Vector3 right = xrRig.transform.right;
        right.y = 0;
        right.Normalize();
        Vector3 move = (forward * input.y + right * input.x) * moveSpeed;
        characterController.Move(move * Time.deltaTime);
    }

    void HandleTurning()
    {
        Vector2 input = rightController.selectAction.action.ReadValue<Vector2>();
        if (Mathf.Abs(input.x) > 0.5f)
        {
            transform.Rotate(0, input.x * turnSpeed * Time.deltaTime, 0);
        }
    }

    public void TeleportTo(Vector3 position)
    {
        characterController.enabled = false;
        transform.position = position;
        characterController.enabled = true;
    }
}
