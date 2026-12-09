;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-lambda-reader.ss" "lang")((modname f-p6-starter) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #t)))
(require spd/tags)

(@assignment exams/2025w2-f/f-p6) ;Do not edit or remove this tag

(@cwl florines)   ;fill in your CWL here

(@problem 1) ;do not edit or delete this line
(@problem 2) ;do not edit or delete this line
(@problem 3) ;do not edit or delete this line
(@problem 4) ;do not edit or delete this line
(@problem 5) ;do not edit or delete this line
(@problem 6) ;do not edit or delete this line

#|

In this problem you will complete the design of a simple search problem solution
by designing a missing function. You may need to design a helper or helpers
for that function.

In mathematics, a Golomb ruler is a set of marks at integer positions along
a ruler such that no two pairs of marks are the same distance apart. 

For example, the Golomb ruler with 4 marks and length 6 has marks 0, 1, 4, 6.
This is a Golomb ruler because there is no repeated distance between any mark:
6 - 4 = 2,
6 - 1 = 5,
4 - 1 = 3,
6 - 0 = 6,
4 - 0 = 4,
1 - 0 = 1,
and all of these differences are distinct.

The analysis of the search tree is in f-p6-figure.pdf. Start by studying that
analysis carefully. Below is the following partially complete program. As you
will see, a lot of work has already been done. In this problem you:
 
  - MUST COMPLETE THE WISH LIST ENTRY with check-expects, a template
    origin tag, and a working function definition 
  - MAY NOT NEED TO, but are PERMITTED to change the check-expects for
    solve, in case your helpers produce results in a different order.
    The autograder will accept any valid results, independent of their
    order.
  - In our solution we found the primitive function `remove` useful. Remove
    consumes a value of any type and a list of any type, and removes the
    first occurrence of the value in the list if it exists.  For example:

    (remove 2 (list 1 2 2 3)) -> (list 1 2 3)
    (remove 5 (list 1 2 3 4)) -> (list 1 2 3 4)
  
  - In our solution we also found the primitive function `abs` useful. Abs
    produces the absolute value of a number. For example:

    (abs 1) -> 1
    (abs -4) -> 4

You may find the provided helper contains-no-dups? helpful. contains-no-dups?
takes a list of Naturals and produces true if there are no dupliates within.
For example:

    (contains-no-dups? (list 1 1)) -> false
    (contains-no-dups? (list 1 2 3)) -> true


NOTE: This problem will be autograded.
      **ALL OF THE FOLLOWING ARE ESSENTIAL** in your solution.
      Failure to follow these requirements may result in receiving zero marks.

 - the functions you design must conform to the wish list entries
 - you must design the function at top-level, with all recipe elements
 - you must include correct @htdf, @signature and @template-origin tags
 - you must not comment out any of the tags
 - your submission must pass the Check Syntax button
 - you must follow all applicable design rules
 - MUST NOT CHANGE the data definitions or example data
 - MUST NOT CHANGE the signature of any function
 - MUST NOT CHANGE the definition of any function for which there
   is already a complete definition

|#

;; Data definitions:

(@htdd SearchState)
(define-struct ss (marks dists candidates))
;; SearchState is (make-ss (listof Natural) (listof Natural) (listof Natural))
;; interp. a node in the search tree, with the:
;;          marks that have already been selected for the ruler
;;          all distances between all marks
;;          candidate marks to add or skip

;; this ss only has a mark at 0; need at least 2 marks to have distance between
(define SS0 (make-ss (list 0) empty (list 1 2 3)))

;; this ss has marks at 1 and 0, the only distance between them is 1
(define SS1 (make-ss (list 1 0) (list 1) (list 4 6)))

;; this ss has marks at 3, 1 and 0, the distances between them are:
;; 3 - 1 = 2
;; 3 - 0 = 3
;; 1 - 0 = 1
(define SS2 (make-ss (list 3 1 0) (list 2 3 1) (list 4 5 6)))


(@htdf solve)
(@signature Natural Natural -> (listof Natural) or false)
;; produce Golomb's ruler of n marks and l length if possible

(check-expect (solve 1 0) (list 0))
(check-expect (solve 2 1) (list 1 0))
(check-expect (solve 3 1) false)
(check-expect (solve 3 3) (list 3 1 0))
(check-expect (solve 4 6) (list 6 4 1 0))


(@template-origin genrec try-catch arb-tree encapsulated)

(define (solve n l)
  (local [;; trivial case:
          ;;  we have n marks or there is no valid Golomb ruler
          ;; reduction step:
          ;;  reduces candidates by making a new ss for each removed candidate,
          ;;  when added to ruler keeps all distances between all marks unique
          ;; termination argument:
          ;;  repeated reductions to (ss-candidates ss) will lead to either a
          ;;  valid Golomb ruler or no Golomb ruler
          (define (solved? ss)
            (= (length (ss-marks ss)) n))
            
          (define (solve/one ss)
            (cond [(solved? ss) (ss-marks ss)]
                  [else
                   (solve/list (next-search-states ss))]))

          (define (solve/list loss)
            (cond [(empty? loss) false]
                  [else
                   (local [(define try (solve/one (first loss)))]
                     (if (not (false? try))
                         try
                         (solve/list (rest loss))))]))]

    (solve/one (make-ss (list 0) empty (build-list l add1)))))

(@htdf next-search-states)
(@signature SearchState -> (listof SearchState))
;; produce next search states by adding each valid choice as a mark
;; !!!
(define (next-search-states ss) empty) ;stub

;; *** Do not edit anything below this line! ***

(@htdf contains-no-dups?)
(@signature (listof Natural) -> Boolean)
;; produce true if the list is unique; i.e. no duplicates

(check-expect (contains-no-dups? empty) true)
(check-expect (contains-no-dups? (list 0 1 2 3)) true)
(check-expect (contains-no-dups? (list 6 7)) true)
(check-expect (contains-no-dups? (list 0 1 1 2)) false)

(@template-origin (listof Natural))
(define (contains-no-dups? lon)
  (cond [(empty? lon) true]
        [else (if (member (first lon) (rest lon))
                  false
                  (contains-no-dups? (rest lon)))]))