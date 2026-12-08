program mubi
    implicit none
    integer :: fd
    print *, mobius(30)
    print*, mobius(12)
    print*, mobius(6)
contains
    function mobius(n) result (mu)
        implicit none
        integer :: n, mu, p, k , term
        if (n == 1) then 
            mu = 1
            return
        end if 
        term = n 
        p = 2 ; k= 0
        do while (term > 1) 
            if (mod(term, p) == 0) then 
                term = term / p 
                if (mod (term, p) == 0) then 
                    mu = 0
                    return
                end if 
                k = k+1
            end if 
        p = p+1
        end do 
        mu = (-1) ** k
    end function mobius
end program mubi