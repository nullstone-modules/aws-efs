# aws-efs
Nullstone datastore creating a network file system using AWS EFS (Elastic File System).

## Backups

`enable_backups` (default `false`) enrolls the file system in the AWS-managed `aws/efs/automatic-backup-plan`: daily backups, kept 35 days.

## TLS

`enforce_tls` (default `false`) attaches a file system policy that denies any access not using TLS. The policy still allows `ClientMount`, `ClientWrite` and `ClientRootAccess` to any principal, so mounts are only refused when they are not encrypted in transit.

With `enforce_tls` on, clients must mount with TLS. The EFS CSI driver does this by default (`encryptInTransit=true`). A plain `mount -t nfs4` without efs-utils `-o tls` will be refused.

## Lifecycle management

`transition_to_ia` (default `0`, off) moves files that have not been accessed for that many days to the Infrequent Access (IA) storage class, which costs a fraction of Standard. Valid values: 1, 7, 14, 30, 60, 90, 180, 270, 365. `transition_to_primary_storage_class` (default `true`) moves a file back to Standard on its first access, so frequently used files do not pay the IA first-byte latency or per-GB access charge.

In Bursting throughput mode, EFS computes the baseline throughput from Standard-class bytes only, so moving most of a file system to IA lowers its baseline. Check `BurstCreditBalance` and actual throughput before enabling this on a hot file system.

## Network access

The file system's security group starts empty. A connected app adds its own tcp/2049 rule.
