;; title: abcoin
;; version: 1.0.0
;; summary: A simple fungible token called abcoin
;; description: Basic SIP-010 compatible fungible token with fixed supply minted to the deployer

;; --------------------------------------------------------------------------
;; token definitions
;; --------------------------------------------------------------------------

(define-fungible-token abcoin)

;; --------------------------------------------------------------------------
;; constants
;; --------------------------------------------------------------------------

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

(define-constant TOKEN-NAME (some "abcoin"))
(define-constant TOKEN-SYMBOL (some "ABC"))
(define-constant TOKEN-DECIMALS u6)
(define-constant TOKEN-SUPPLY (* u1000000 u1000000)) ;; 1,000,000 ABC with 6 decimals

;; --------------------------------------------------------------------------
;; data vars
;; --------------------------------------------------------------------------

(define-data-var total-supply uint u0)
(define-data-var owner (optional principal) none)

;; --------------------------------------------------------------------------
;; public functions
;; --------------------------------------------------------------------------

;; one-time initialization to mint the fixed supply to the first caller
(define-public (initialize)
  (begin
    (match (var-get owner)
      some-owner
        (err u102) ;; already initialized
        (begin
          (var-set owner (some tx-sender))
          (var-set total-supply TOKEN-SUPPLY)
          (ft-mint? abcoin TOKEN-SUPPLY tx-sender)))))

;; transfer tokens to a recipient
(define-public (transfer (amount uint) (sender principal) (recipient principal))
  (begin
    (if (not (is-eq sender tx-sender))
        ERR-NOT-AUTHORIZED
        (match (ft-transfer? abcoin amount sender recipient)
          success (ok success)
          error ERR-INSUFFICIENT-BALANCE))))

;; --------------------------------------------------------------------------
;; read-only functions
;; --------------------------------------------------------------------------

(define-read-only (get-name)
  TOKEN-NAME
)

(define-read-only (get-symbol)
  TOKEN-SYMBOL
)

(define-read-only (get-decimals)
  (ok TOKEN-DECIMALS)
)

(define-read-only (get-total-supply)
  (ok (var-get total-supply))
)

(define-read-only (get-balance (account principal))
  (ok (ft-get-balance abcoin account))
)
