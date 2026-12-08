program floyd_warshall
    implicit none
    integer, parameter :: n = 8, INF = 999
    integer :: d(n, n), i, j, k
    character(len=1) :: v_name(n) = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'z']

    ! Read initial weight matrix from "floyd_matrix.txt"
    open(unit=10, file='inq3.txt', status='old')
    do i = 1, n
        read(10, *) (d(i, j), j = 1, n)
    end do
    close(10)

    ! Floyd's Algorithm (matching pseudocode in Question 3)
    do i = 1, n
        do j = 1, n
            do k = 1, n
                if (d(j, i) + d(i, k) < d(j, k)) then
                    d(j, k) = d(j, i) + d(i, k)
                end if
            end do
        end do
    end do

    ! Display the complete Shortest Path Distance Matrix
    print *, "Shortest Path Distance Matrix:"
    write(*, '(4X, 8(A4))') (v_name(j), j = 1, n)
    do i = 1, n
        write(*, '(A2, 2X, 8I4)') v_name(i), (d(i, j), j = 1, n)
    end do

    print *, "-------------------------------------------------"
    print *, "Answers to Specific Pairs:"
    print *, "(a) Shortest distance between a and z =", d(1, 8)
    print *, "(b) Shortest distance between a and d =", d(1, 4)
    print *, "(c) Shortest distance between a and f =", d(1, 6)
    print *, "(d) Shortest distance between c and f =", d(3, 6)
    print *, "(e) Shortest distance between b and z =", d(2, 8)
    print *, "-------------------------------------------------"

end program floyd_warshall