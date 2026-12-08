program q3
    implicit none
    
    integer, parameter :: n = 8
    integer, parameter :: inf = 9999

    integer :: d(n,n)
    integer :: i, j, k
    character(len=1) :: vname(n) = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'z']

    open(unit = 20, file='inq3.txt', action='read')
    do i = 1, n 
        read(20,*) (d(i, j), j =1, n)
    end do 
    close(20)

    do i = 1, n
        do j = 1, n
            do k = 1, n
                if (d(j, i) + d(i, k) < d(j, k)) then
                    d(j, k) = d(j, i) + d(i, k)
                end if
            end do
        end do
    end do
    
    open(unit = 10, file = 'outq3.txt', action='write')
    write(10, *) 'Shortest path distance matrix'
    write(10, '(4X, 8(A4))') (vname(i), i=1,n)
    do i = 1, n 
        write(10, '(a2, 2x, 8i4)') vname(i), (d(i, j), j=1,n)
    end do

    write(10, *) "-------------------------------------------------"
    write(10, *) "Answers to Specific Pairs:"
    write(10, '(a, i4)') "(a) Shortest distance between a and z =", d(1, 8)
    write(10, '(a, i4)') "(b) Shortest distance between a and d =", d(1, 4)
    write(10, '(a, i4)') "(c) Shortest distance between a and f =", d(1, 6)
    write(10, '(a, i4)') "(d) Shortest distance between c and f =", d(3, 6)
    write(10, '(a, i4)') "(e) Shortest distance between b and z =", d(2, 8)
    write(10, *) "-------------------------------------------------"

    close(10)
end program q3