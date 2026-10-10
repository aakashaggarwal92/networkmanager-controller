	// Attachment.ResourceArn identifies the attached VPC, while the tag APIs
	// require the Network Manager attachment ARN constructed from its ID.
	if delta.DifferentAt("Spec.Tags") {
		if arn := rm.attachmentARN(latest.ko.Status.AttachmentID); arn != nil {
			if err := syncTags(
				ctx, rm.sdkapi, rm.metrics, *arn,
				desired.ko.Spec.Tags, latest.ko.Spec.Tags,
			); err != nil {
				return nil, err
			}
		}
	}
	if !delta.DifferentExcept("Spec.Tags") {
		// Only tags changed. UpdateVpcAttachment has no Tags field and must
		// not be called for a tag-only change.
		return desired, nil
	}
