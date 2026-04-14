import os
import json
import boto3
from datetime import datetime, timezone, timedelta

ec2 = boto3.client("ec2")

BACKUP_TAG_KEY = os.getenv("BACKUP_TAG_KEY", "Backup")
BACKUP_TAG_VALUE = os.getenv("BACKUP_TAG_VALUE", "ami")
RETENTION_DAYS = int(os.getenv("RETENTION_DAYS", "3"))
AMI_NAME_PREFIX = os.getenv("AMI_NAME_PREFIX", "Nginx")
NO_REBOOT = os.getenv("NO_REBOOT", "true").lower() == "true"


def list_instances_by_tag(tag_key: str, tag_value: str):
    """Return list of instance IDs that match tag_key=tag_value and are in running/stopped state."""
    paginator = ec2.get_paginator("describe_instances")
    instance_ids = []

    filters = [
        {"Name": f"tag:{tag_key}", "Values": [tag_value]},
        {"Name": "instance-state-name", "Values": ["running", "stopped"]},
    ]

    for page in paginator.paginate(Filters=filters):
        for r in page.get("Reservations", []):
            for inst in r.get("Instances", []):
                instance_ids.append(inst["InstanceId"])

    return instance_ids


def create_ami(instance_id: str, name_prefix: str):
    ts = datetime.now(timezone.utc).strftime("%Y%m%d-%H%M%SZ")
    ami_name = f"{name_prefix}-{instance_id}-{ts}"

    resp = ec2.create_image(
        InstanceId=instance_id,
        Name=ami_name,
        Description=f"Automated AMI backup for {instance_id} at {ts}",
        NoReboot=NO_REBOOT,
        TagSpecifications=[
            {
                "ResourceType": "image",
                "Tags": [
                    {"Key": "CreatedBy", "Value": "Lambda"},
                    {"Key": "BackupType", "Value": "AMI"},
                    {"Key": "SourceInstanceId", "Value": instance_id},
                    {"Key": BACKUP_TAG_KEY, "Value": BACKUP_TAG_VALUE},
                    {"Key": "CreatedAtUTC", "Value": ts},
                ],
            }
        ],
    )

    return resp["ImageId"], ami_name


def cleanup_old_amis(retention_days: int, tag_key: str, tag_value: str):
    """
    Deregister AMIs older than retention_days and delete their snapshots.
    Only deletes AMIs that match tag_key=tag_value AND CreatedBy=Lambda (safety).
    """
    cutoff = datetime.now(timezone.utc) - timedelta(days=retention_days)

    paginator = ec2.get_paginator("describe_images")
    images = []

    filters = [
        {"Name": f"tag:{tag_key}", "Values": [tag_value]},
        {"Name": "tag:CreatedBy", "Values": ["Lambda"]},
        # Only owned by us
    ]

    for page in paginator.paginate(Owners=["self"], Filters=filters):
        images.extend(page.get("Images", []))

    deleted = []
    for img in images:
        # CreationDate format: "2026-02-06T01:23:45.000Z"
        created = datetime.fromisoformat(img["CreationDate"].replace("Z", "+00:00"))
        if created >= cutoff:
            continue

        image_id = img["ImageId"]

        # Collect snapshots linked to this AMI
        snapshot_ids = []
        for mapping in img.get("BlockDeviceMappings", []):
            ebs = mapping.get("Ebs")
            if ebs and "SnapshotId" in ebs:
                snapshot_ids.append(ebs["SnapshotId"])

        # Deregister AMI
        ec2.deregister_image(ImageId=image_id)

        # Delete snapshots (best-effort)
        for sid in snapshot_ids:
            try:
                ec2.delete_snapshot(SnapshotId=sid)
            except Exception as e:
                # If snapshot is in use or already deleted, just record error
                pass

        deleted.append({"image_id": image_id, "snapshots": snapshot_ids})

    return deleted


def lambda_handler(event, context):
    # 1) Find instances to backup
    instance_ids = list_instances_by_tag(BACKUP_TAG_KEY, BACKUP_TAG_VALUE)

    created = []
    for iid in instance_ids:
        image_id, name = create_ami(iid, AMI_NAME_PREFIX)
        created.append({"instance_id": iid, "image_id": image_id, "name": name})

    # 2) Cleanup old AMIs
    deleted = cleanup_old_amis(RETENTION_DAYS, BACKUP_TAG_KEY, BACKUP_TAG_VALUE)

    return {
        "statusCode": 200,
        "body": json.dumps(
            {
                "instances_matched": len(instance_ids),
                "amis_created": created,
                "amis_deleted": deleted,
                "retention_days": RETENTION_DAYS,
                "no_reboot": NO_REBOOT,
            },
            default=str,
        ),
    }
