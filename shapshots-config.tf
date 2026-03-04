resource "yandex_compute_snapshot_schedule" "daily" {
  name = "daily_snapshot"

  schedule_policy {
    expression = "10 1 * * *"
  }

  snapshot_count = 7

  snapshot_spec {
    description = "daily snapshots from last 7 days"

  }

  disk_ids = [yandex_compute_instance.bastion.boot_disk[0].disk_id,
              yandex_compute_instance.elastic_search.boot_disk[0].disk_id,
              yandex_compute_instance.kibana.boot_disk[0].disk_id,
              yandex_compute_instance.zabbix.boot_disk[0].disk_id,
              yandex_compute_instance.webserver_a.boot_disk[0].disk_id,
              yandex_compute_instance.webserver_b.boot_disk[0].disk_id,
              
              ]
}