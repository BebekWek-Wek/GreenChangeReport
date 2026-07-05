#' @title Monitor Status dan Daftar Stasiun
#' @description Fungsi untuk melihat daftar stasiun beserta status operasionalnya.
#'
#' @return Menampilkan data frame berisi ID stasiun, lokasi, dan status.
#' @export
lihat_stasiun <- function() {
  # Database internal sederhana untuk Operator
  stasiun_data <- data.frame(
    id = c("ST-SLM", "ST-BTL", "ST-KLP", "ST-GNG", "ST-YGY"),
    lokasi = c("Sleman", "Bantul", "Kulon Progo", "Gunungkidul", "Kota Yogyakarta"),
    status = c("Aktif", "Aktif", "Maintenance", "Aktif", "Aktif"),
    stringsAsFactors = FALSE
  )

  cat("==========================================\n")
  cat("      DAFTAR STASIUN PENGISIAN DIY        \n")
  cat("==========================================\n")

  # Menampilkan data dengan format yang rapi
  print(stasiun_data, row.names = FALSE)

  cat("==========================================\n")
  message("Sistem Siap. Semua stasiun terdeteksi.")
}

#' @title Cek Status Spesifik Stasiun
#' @description Memantau status terkini dari stasiun tertentu.
#'
#' @param station_id ID stasiun yang ingin dicek (contoh: "ST-SLM")
#' @export
cek_status <- function(station_id) {
  stasiun_data <- data.frame(
    id = c("ST-SLM", "ST-BTL", "ST-KLP", "ST-GNG", "ST-YGY"),
    status = c("Aktif", "Aktif", "Maintenance", "Aktif", "Aktif")
  )

  # Cek apakah ID ada
  if (!(station_id %in% stasiun_data$id)) {
    stop("ID stasiun tidak ditemukan!")
  }

  status_terkini <- stasiun_data$status[stasiun_data$id == station_id]

  cat("Stasiun [", station_id, "] saat ini:", status_terkini, "\n")
}
