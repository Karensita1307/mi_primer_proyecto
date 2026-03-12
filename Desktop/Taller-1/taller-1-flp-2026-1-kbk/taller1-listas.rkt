#lang eopl
#|
<map> ::= '()              empty-map()
      ::= <entry> <map>    non-empty-map(ent, mp)

<entry> ::= <key> <value>  entry(k, v)

<key> ::= <int>            key-int(i)
      ::= <symbol>         key-sym(s)

<value> ::= <int>          val-int(i)
        ::= <symbol>       val-sym(s)
        ::= <lint>         val-lint(lst)
        ::= <lsym>         val-lsym(lst)

<lint> ::= '()             empty-lint()
       ::= <int> <lint>    non-empty-lint(num, lst)

<lsym> ::= '()             empty-lsym()
       ::= <symbol> <lsym> non-empty-lsym(sym, lst)
|#

;; ------- CONSTRUCTORES (Interfaz del TAD) -------

(define empty-map
  (lambda ()
    '(empty-map)))

(define non-empty-map
  (lambda (ent mp)
    (list 'non-empty-map ent mp))) 

(define entry
  (lambda (k v)
    (list 'entry k v)))

(define key-int
  (lambda (i)
    (list 'key-int i)))

(define key-sym
  (lambda (s)
    (list 'key-sym s)))

(define val-int
  (lambda (i)
    (list 'val-int i)))

(define val-sym
  (lambda (s)
    (list 'val-sym s)))

(define val-lint
  (lambda (lst)
    (list 'val-lint lst)))

(define val-lsym
  (lambda (lst)
    (list 'val-lsym lst)))

(define empty-lint
  (lambda ()
    '(empty-lint)))

(define non-empty-lint
  (lambda (num lst)
    (list 'non-empty-lint num lst))) 

(define empty-lsym
  (lambda ()
    '(empty-lsym)))

(define non-empty-lsym
  (lambda (sym lst)
    (list 'non-empty-lsym sym lst)))

;; ------- PREDICADOS -------

(define empty-map?
  (lambda (map)
    (equal? (car map) 'empty-map)))

(define non-empty-map?
  (lambda (map)
    (equal? (car map) 'non-empty-map)))

(define entry?
  (lambda (entry)
    (equal? (car entry) 'entry)))

(define key-int?
  (lambda (key)
    (equal? (car key) 'key-int)))

(define key-sym?
  (lambda (key)
    (equal? (car key) 'key-sym)))

(define val-int?
  (lambda (value)
    (equal? (car value) 'val-int)))

(define val-sym?
  (lambda (value)
    (equal? (car value) 'val-sym)))

(define val-lint?
  (lambda (value)
    (equal? (car value) 'val-lint)))

(define val-lsym?
  (lambda (value)
    (equal? (car value) 'val-lsym)))

(define empty-lint?
  (lambda (lint)
    (equal? (car lint) 'empty-lint)))

(define non-empty-lint?
  (lambda (lint)
    (equal? (car lint) 'non-empty-lint)))

(define empty-lsym?
  (lambda (lsym)
    (equal? (car lsym) 'empty-lsym)))

(define non-empty-lsym?
  (lambda (lsym)
    (equal? (car lsym) 'non-empty-lsym)))

;; ------- EXTRACTORES -------

(define non-empty-map->ent
  (lambda (map)
    (cadr map)))

(define non-empty-map->mp
  (lambda (map)
    (caddr map))) 

(define entry->k
  (lambda (entry)
    (cadr entry)))

(define entry->v
  (lambda (entry)
    (caddr entry)))

(define key-int->i
  (lambda (key)
    (cadr key)))

(define  key-sym->s
  (lambda (key)
    (cadr key)))

(define val-int->i
  (lambda (value)
    (cadr value)))

(define val-sym->s
  (lambda (value)
    (cadr value)))

(define val-lint->lst
  (lambda (value)
    (cadr value)))

(define val-lsym->lst
  (lambda (value)
    (cadr value)))

(define non-empty-lint->num
  (lambda (lint)
    (cadr lint)))

(define non-empty-lint->lst
  (lambda (lint)
    (caddr lint)))

(define non-empty-lsym->sym
  (lambda (lsym)
    (cadr lsym)))

(define non-empty-lsym->lst
  (lambda (lsym)
    (caddr lsym)))
