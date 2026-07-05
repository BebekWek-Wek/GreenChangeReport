library(testthat)
library(GreenChangeReport)

test_that("Fungsi monitor bekerja dengan benar", {
  # Gunakan expect_output untuk fungsi yang menggunakan cat()
  expect_output(lihat_stasiun())
  expect_output(cek_status("ST-SLM"))

  # Tes error handling
  expect_error(cek_status("ID-NGASAL"))
})
