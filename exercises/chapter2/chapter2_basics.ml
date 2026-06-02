(** [square x] is [x] squared *)
let square x = x * x

(** [cube x] is [x] cubed *)
let cube x = x * x * x

(** [is_even n] is whether [n] is even. *)
let is_even n = n mod 2 = 0

(** [area_of_cicle r] is the area of circle with radius [r]. *)
let area_of_cicle r =
  Float.pi *. r *. r

(** [fact n] is [n]!.
    Requires: [n >= 0]. *)
let rec fact n =
  if n = 0 then 1 else n * fact (n - 1)


(** [fact_tr n] is [n!]
    Requires: [n >= 0] *)
let fact_tr n =
  let rec aux n acc =
    if n = 0 then acc else aux (n - 1) (acc * n)
  in
  aux n 1

let () = assert (square 3 = 9)
let () = assert (cube 2 = 8)
let () = assert (is_even 4 = true)
let () = assert (is_even 5 = false)
let () = assert (fact 5 = 120)
let () = assert (fact_tr 5 = 120)
