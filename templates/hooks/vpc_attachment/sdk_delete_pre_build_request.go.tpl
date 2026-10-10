	// If CreateVpcAttachment failed before returning an identifier, there is no
	// AWS attachment to delete and the finalizer can be released.
	if r.ko.Status.AttachmentID == nil {
		return nil, nil
	}
