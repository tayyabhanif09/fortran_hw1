program loss_of_significance_demo
    implicit none
    real(kind=8) :: x1, x2, fx1, fx2, approx_diff, actual_diff

    ! Very close x-values
    x1 = 1.0d0
    x2 = 1.0d0 + 1.0d-8

    ! f(x) = sqrt(x^2 + 1) - 1
    fx1 = sqrt(x1**2 + 1.0d0) - 1.0d0
    fx2 = sqrt(x2**2 + 1.0d0) - 1.0d0

    ! Direct subtraction (causes loss of significance)
    approx_diff = (fx2 - fx1) / (x2 - x1)

    ! Improved (algebraically stable) formula
    actual_diff = x1 / sqrt(x1**2 + 1.0d0)

    print *, "----------------------------------------"
    print *, "Loss of Significance Example"
    print *, "----------------------------------------"
    print *, "Naive difference quotient:", approx_diff
    print *, "Stable derivative formula: ", actual_diff
    print *, "----------------------------------------"
end program loss_of_significance_demo
