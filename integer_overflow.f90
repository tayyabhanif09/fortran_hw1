program integer_overflow_demo
    implicit none
    integer(kind=4) :: a, b, c
    integer(kind=8) :: large_sum

    ! Assigning large integer values
    a = 2000000000
    b = 1000000000

    ! Intentional overflow in 32-bit integer
    c = a + b

    ! Correct calculation using 64-bit integer
    large_sum = int(a, kind=8) + int(b, kind=8)

    print *, "----------------------------------------"
    print *, "Demonstration of Integer Overflow"
    print *, "----------------------------------------"
    print *, "32-bit result (overflowed):", c
    print *, "64-bit result (correct):   ", large_sum
    print *, "----------------------------------------"
end program integer_overflow_demo
