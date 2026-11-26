test_that("qllogis works with log.p = TRUE", {
  p <- c(0.1, 0.25, 0.5, 0.75, 0.9)
  expect_equal(
    qllogis(log(p), shape = 2, scale = 3, log.p = TRUE),
    qllogis(p, shape = 2, scale = 3, log.p = FALSE)
  )
  expect_equal(
    qllogis(log(p), shape = 2, scale = 3, lower.tail = FALSE, log.p = TRUE),
    qllogis(p, shape = 2, scale = 3, lower.tail = FALSE, log.p = FALSE)
  )
  expect_equal(
    pllogis(qllogis(log(p), shape = 1.5, scale = 2.5, log.p = TRUE),
            shape = 1.5, scale = 2.5, log.p = TRUE),
    log(p)
  )
})
