program hamilton_circuit
    implicit none
    integer, parameter :: n = 5
    integer :: w(n,n), v(n+1), best(n+1)
    integer :: i, j, k, l, m
    integer :: total, minw
    logical :: ok
    character(len=6), parameter :: name='abcdea'
    character(len=20) :: s

    open(unit = 20, file='matrix.txt', action='read')
    open(unit = 10, file = 'outq2.txt', action ='write')

    do i = 1, n 
        read(20, *) (w(i, j), j=1,n)
    end do 
    read(20, '(A)') s 
    close(20)

    ok = (len_trim(s) == 6)
    do i = 1, 6
        v(i) = index(name, s(i:i))
        if(v(i) == 0) ok = .false.
    end do 

    if (v(1) /= v(6)) ok = .false.
    do i =1, 4
        do j = i+1, 5
            if(v(i) == v(j)) ok = .false.
        end do 
    end do 

    if (ok) then
        total = 0
        do i = 1, 5
            total = total + w(v(i), v(i+1))
        end do 
        write(10, *) "It is hamiltonial circuit and total weight is = ", total
    else
        write(10, *) "It is not a hamiltonial circuit."
    end if 

    minw = huge(minw)
    v(1) = 1
    v(6) = 1
    do i =2, 5
        do j = 2, 5
            do k = 2, 5
                do l = 2, 5
                    if (i/=j .and. i /= k .and. i /= l .and. j /= k .and. j /= l .and. k /= l) then
                        v(2:5) = [i, j, k, l]
                        total = 0
                        do m = 1, 5
                            total = total + w(v(m), v(m+1))
                        end do 
                        if (total < minw) then 
                            minw = total 
                            best = v 
                        end if 
                    end if 
                end do 
            end do 
        end do 
    end do 

    write(10, *) "Maximum hamilton circuit: ", (name(best(i):best(i)), i = 1, 6)
    write(10, *) "Minimum total weight = ", minw

    close(10)

end program hamilton_circuit