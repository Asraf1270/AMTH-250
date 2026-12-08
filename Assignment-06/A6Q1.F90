program a6q1
    implicit none
    real :: tem(50)
    integer, parameter :: n = 50
    integer :: i, a(50), b(50), c(50), j, k, comp, swap, temp
    integer :: x1, x2, x3
    call RANDOM_SEED()
    call RANDOM_NUMBER(tem)
    !PRINT*, tem
    do i = 1, 50
        a(i) = int(tem(i) * 500) + 1
        ! print*, a(i)
    end do
    b = a 
    c = a 
    comp = 0
    swap = 0
    ! Bouble sort
    do i = 1, n-1
        do j = 1, n-i
            comp = comp + 1
            if (b(j) > b(j+1)) then
                temp = b(j)
                b(j) = b(j + 1)
                b(j+1) = temp 
                swap = swap + 1
            end if 
        end do 
    end do
    print*, "Total comparision: ", comp 
    print*, "Total swap:        ", swap
    

    ! insertion sort algorithm
    do j = 2, n
        i = 1 
        do while (c(j) > c(i))
            i = i + 1
        end do
        temp = c(j)
        do k = 0, j-i-1
            c(j-k) = c(j-k-1)
        end do 
        c(i) = temp 
    end do
    do i = 1, 50
        print*,i, b(i), c(i)
    end do

    ! Binary search
    
    x1 = a(30)
    x2 = 439
    x3 = 469

    call binary_search(x1, b, n)
    call binary_search(x2, b, n)
    call binary_search(x3, b, n)

contains

    subroutine binary_search(x, arr, n)
        implicit none
        integer :: x, n 
        integer :: arr(n)
        integer :: i, j, m, loc
        i = 1
        j = n 
        do while (i < j)
            m = (i+j) / 2 
            if (x > arr(m)) then
                i = m+ 1
            else 
                j = m 
            end if 
        end do 
        if (x == arr(i)) then 
            loc = i 
        else 
            loc = 0 
        end if 

        if (loc /= 0) then 
            print*, "Value = ", x, "Found at position ", loc
        else 
            print*, "Value = ", x, "Not present in the list"
        end if
    end subroutine binary_search
end program a6q1