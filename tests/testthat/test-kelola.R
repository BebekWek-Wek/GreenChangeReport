library(testthat)
library(GreenChangeReport)

test_that("Fungsi input_penggunaan bekerja dengan benar", {
  # Menggunakan capture.output agar tidak dianggap "noise"
  expect_output(input_penggunaan("ST-SLM", 150))

  # Tes error handling
  expect_error(input_penggunaan("ST-SLM", -50))
})
