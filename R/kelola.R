#' @title Kelola Penggunaan Energi
#' @description Fungsi untuk mencatat penggunaan energi dan memberikan ringkasan operasional.
#'
#' @param station_id ID stasiun yang dikelola
#' @param kwh_terpakai Jumlah energi yang dikonsumsi (dalam kWh)
#'
#' @return Ringkasan aktivitas operasional
#' @export
input_penggunaan <- function(station_id, kwh_terpakai) {

  # Validasi sederhana agar input masuk akal
  if (kwh_terpakai < 0) {
    stop("Error: kWh tidak boleh negatif!")
  }

  # Simulasi penyimpanan data (bisa dikembangkan ke file CSV/Database)
  cat("==========================================\n")
  cat("     LOG PENGGUNAAN ENERGI TERCATAT       \n")
  cat("==========================================\n")
  cat("ID Stasiun  :", station_id, "\n")
  cat("Energi      :", kwh_terpakai, "kWh\n")
  cat("Timestamp   :", as.character(Sys.time()), "\n")
  cat("==========================================\n")
  message("Data berhasil disimpan ke sistem operasional.")
}

#' @title Ringkasan Operasional Stasiun
#' @description Menampilkan ringkasan performa energi berdasarkan input data.
#'
#' @param station_id ID stasiun
#' @param total_kwh Total energi dari berbagai transaksi
#' @export
ringkasan_energi <- function(station_id, total_kwh) {
  # Logika analisis cepat untuk operator
  biaya_estimasi <- total_kwh * 1500 # Contoh tarif per kWh

  cat("--- ANALISIS RINGKASAN OPERASIONAL ---\n")
  cat("Lokasi Stasiun :", station_id, "\n")
  cat("Total Konsumsi :", total_kwh, "kWh\n")
  cat("Estimasi Biaya : Rp", format(biaya_estimasi, big.mark="."), "\n")

  if (total_kwh > 500) {
    cat("Status         : BEBAN TINGGI (Perlu Monitoring)\n")
  } else {
    cat("Status         : NORMAL\n")
  }
  cat("--------------------------------------\n")
}
