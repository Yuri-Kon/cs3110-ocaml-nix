(** [validate_date d m] is whether [d] is valid day in month [m]. *)
let validate_date d m =
  d >= 0
  &&
    if m = "Feb" then d <= 28
    else if m = "Apr" || m = "Jun" || m = "Sep" || m = "Nov"
    then d <= 30
    else if m = "Jan" || m = "Mar" || m = "May" || m = "Jul" || m = "Aug" || m = "Oct" || m = "Feb"
    then d <= 31
    else false

let () = assert (validate_date 30 "Feb" = false)
let () = assert (validate_date 23 "Feb" = true)
let () = assert (validate_date 30 "Nov" = true)

(** [fib n] is the [n]th Fibonacci number. *)
let rec fib n =
  if n = 1 || n = 2 then 1
  else fib (n - 1) + fib (n - 2)

let () = assert (fib 1 = 1)
let () = assert (fib 2 = 1)
let () = assert (fib 3 = 2)
let () = assert (fib 4 = 3)
let () = assert (fib 5 = 5)

(** [fib_fast n] is the [n]th Fibonacci number.
    Requires [n > 0]. *)
let fib_fast n =
  let rec h n pp p =
    if n = 1 then p
    else h (n - 1) p (pp + p)
  in
  h n 0 1

let () = assert (fib_fast 1 = 1)
let () = assert (fib_fast 2 = 1)
let () = assert (fib_fast 3 = 2)
let () = assert (fib_fast 4 = 3)
let () = assert (fib_fast 5 = 5)
  
let () = assert (fib_fast 20 = fib 20)

(** [first_negative_fib n] is the first number to make Fibonacci negative. *)
let rec first_negative_fib n =
  if fib_fast n < 0 then n
  else first_negative_fib (n + 1)

(** [divide ~numerator ~denominator] is [numerator / denominator]. *)
let divide ~numerator ~denominator =
  numerator /. denominator

(** [x +/. y] is the average of [x] and [y] *)
let ( +/. ) x y =
  (x +. y) /. 2.0

let average_with_10 =
  ( +/. ) 10.0

let describe_fib n =
  let result = fib_fast n
  in
  print_endline ("fib(" ^ string_of_int n ^ ") = " ^ string_of_int result)

