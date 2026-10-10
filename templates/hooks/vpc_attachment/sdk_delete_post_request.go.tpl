	// DeleteAttachment can reject a request while a Cloud WAN state transition
	// is still in progress. Requeue this specific transient validation response;
	// other validation errors retain their normal terminal behavior.
	if err != nil && isAttachmentStateTransitionError(err) {
		return r, requeueWaitWhileDeleting
	}
	// A successful DeleteAttachment call starts an asynchronous transition.
	// Keep the finalizer until a later ReadOne observes ResourceNotFoundException.
	if err == nil {
		return r, requeueWaitWhileDeleting
	}
