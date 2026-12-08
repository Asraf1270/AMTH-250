program base_expansion
    implicit none
    
    integer :: n, b, q, k, i, verified_value
    integer, dimension(200) :: a
    
    ! Ask for input
    print *, "Enter n and b separated by a space (e.g., 43 2):"
    read *, n, b
    
    ! ECHO THE INPUT BACK TO THE SCREEN
    print *, "DEBUG: You entered n = ", n, " and b = ", b
    
    ! IMMEDIATE STOP IF B IS WRONG
    if (b <= 1) then
        print *, "CRITICAL ERROR: b is less than or equal to 1. Stopping."
        stop
    end if
    
    ! The Algorithm
    q = n
    k = 0
    
    do while (q /= 0)
        a(k) = mod(q, b)  
        q = q / b         
        k = k + 1         
    end do
    
    ! Print the Base-b Expansion
    print *, "The base-", b, " expansion of ", n, " is:"
    do i = k - 1, 0, -1
        write(*, '(I0)', advance='no') a(i)  
    end do
    print *  
    
    ! Verification
    verified_value = 0
    do i = k - 1, 0, -1
        verified_value = verified_value * b + a(i)
    end do
    
    ! Show Verification Result
    print *, "Verification: converting back to decimal gives ", verified_value
    
    if (verified_value == n) then
        print *, "Status: SUCCESS (Matches original number)"
    else
        print *, "Status: FAILED"
    end if

end program base_expansion