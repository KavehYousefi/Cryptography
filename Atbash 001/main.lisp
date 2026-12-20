;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 
;; This program furnishes an encoder and a decoder for the Atbash
;; cipher, a specimen based upon the substitution of letters from an
;; alphabet by other members from the same, the cambistry being founded
;; upon the location of a plaintext symbol's distance from the alphabet
;; start, thilk defines the cipher symbol's location from this
;; provenance's desinence, and vice versa.
;; 
;; 
;; Concept
;; =======
;; The Atbash cipher constitutes an encryption method based upon the
;; substitution of a letter from an alphabet by another specimen desumed
;; from the same provenance, the encoding gestion ensuing from a
;; replacement of the plaintext symbol with an offset x from the
;; alphabet's starting point by the letter with the same offset x from
;; the alphabet's terminal point; while the decoding employs the cipher
;; symbol's offset x from the alphabet end position to obtain the
;; plaintext symbol with the offset x from the start point.
;; 
;; The ponibility of the Atbash cipher's fons et origo constitutes the
;; Hebrew alphabet, a componency of 22 letters; natheless, the
;; principle's applicability unto any ordered symbol sequences embues
;; its concinnity for the 26-membership Latin alphabet with enker
;; sickerness.
;; 
;; 
;; Encoding
;; ========
;; The enciphering gestion's ostension, entalented with formality as the
;; paravaunt agency, shall be elucidated alow.
;; 
;; == CONCEPT ==
;; Given:
;;   A: An alphabet as an ordered sequence tallying m letters,
;;      where m >= 0.
;;   p: The plaintext symbol to encode.
;; 
;; Desired:
;;   c: The cipher symbol corresponding to the plaintext letter p.
;; 
;; Adminicula:
;;   i: The one-based position of the plaintext symbol p from the
;;      alphabet A to encode; with 1 <= i <= m.
;;   j: The one-based position of the cipher symbol c from the
;;      alphabet A which encodes plaintext symbol c at the position i;
;;      with 1 <= j <= m.
;; 
;; It holds:
;;   i = position of symbol p in alphabet A
;;   j = m - (i - 1)
;;   c = A(j)
;; 
;; == PSEUDOCODE ==
;; The following pseudocode description's wike shall be imposed in a
;; more formal plasmature's vouchsafement:
;; 
;; encodeSymbol (A, p)
;;   Purpose:
;;     Returns the cipher symbol affiliated with the plaintext letter p
;;     in the alphabet A.
;;   
;;   Input:
;;     A: The alphabet which provides both the plaintext and cipher
;;        symbols.
;;     p: The plaintext symbol from A to encode.
;;   
;;   Output:
;;     c: The encoded plaintext symbol p, also desumed from A.
;;   
;;   Local definitions:
;;     m: The tally of symbols comprising the alphabet A.
;;     i: The one-based position of the plaintext symbol p in A.
;;     j: The one-based position of the cipher    symbol c in A.
;;   
;;   Process:
;;     let m <- |A|
;;     let i <- position of p in A
;;     let j <- m - (i - 1)
;;     let c <- A(j)
;;     
;;     return c
;; end function
;; 
;; encodeText (A, plaintext)
;;   Purpose:
;;     Returns a cipher text string which encodes the plaintext
;;     utilizing the alphabet A.
;;   
;;   Input:
;;     A:          The alphabet which provides both the plaintext and
;;                 cipher symbols.
;;     plaintext:  A string of plaintext symbols to encode. This
;;                 sequence may also incorporate symbols forinsecal to
;;                 the alphabet A, which are retained in an ipsissima
;;                 verba fashion in the output sequence cipherText.
;;   
;;   Output:
;;     cipherText: The encoded plaintext. Symbols desumed from the
;;                 plaintext which do not partake of the alphabet A are
;;                 copied verbatim.
;;   
;;   Process:
;;     let cipherText <- empty sequence
;;     
;;     for each plaintext symbol p in plaintext do
;;       if the alphabet A contains p then
;;         let c <- encodeSymbol(A, p)
;;         append c to cipherText
;;       else
;;         append p to cipherText
;;       end if
;;     end for
;;     
;;     return cipherText
;; end function
;; 
;; 
;; Decoding
;; ========
;; The process involving the obtention of the plaintext from the cipher
;; symbols limns the athwart principle's application to the enciphering
;; effort.
;; 
;; == CONCEPT ==
;; Given:
;;   A: An alphabet as an ordered sequence tallying m letters,
;;      where m >= 0.
;;   c: The cipher symbol to decode.
;; 
;; Desired:
;;   p: The plaintext symbol corresponding to the plaintext letter c.
;; 
;; Adminicula:
;;   j: The one-based position of the cipher symbol c from the
;;      alphabet A which encodes plaintext symbol c at the position i;
;;      with 1 <= j <= m.
;;   i: The one-based position of the plaintext symbol p from the
;;      alphabet A to encode; with 1 <= i <= m.
;; 
;; It holds:
;;   j = position of symbol c in alphabet A
;;   i = m - (i - 1)
;;   p = A(i)
;; 
;; == PSEUDOCODE ==
;; The following pseudocode description's wike shall be imposed in a
;; more formal plasmature's vouchsafement:
;; 
;; decodeSymbol (A, c)
;;   Purpose:
;;     Returns the plaintext symbol affiliated with the cipher letter c
;;     in the alphabet A.
;;   
;;   Input:
;;     A: The alphabet which provides both the plaintext and cipher
;;        symbols.
;;     c: The cipher symbol from A to decode.
;;   
;;   Output:
;;     p: The decoded plaintext symbol c, also desumed from A.
;;   
;;   Local definitions:
;;     m: The tally of symbols comprising the alphabet A.
;;     j: The one-based position of the cipher    symbol c in A.
;;     i: The one-based position of the plaintext symbol p in A.
;;   
;;   Process:
;;     let m <- |A|
;;     let j <- position of c in A
;;     let i <- m - (j - 1)
;;     let c <- A(i)
;;     
;;     return p
;; end function
;; 
;; decodeText (A, cipherText)
;;   Purpose:
;;     Returns a plaintext string which decodes the cipherText
;;     utilizing the alphabet A.
;;   
;;   Input:
;;     A:          The alphabet which provides both the plaintext and
;;                 cipher symbols.
;;     cipherText: A string of cipher symbols to decode.
;;   
;;   Output:
;;     plaintext:  A string of plaintext symbols obtained by decoding
;;                 the cipherText.
;;   
;;   Process:
;;     let plaintext <- empty sequence
;;     
;;     for each cipher text symbol c in cipherText do
;;       let p <- decodeSymbol(A, c)
;;       append p to plaintext
;;     end for
;;     
;;     return plaintext
;; end function
;; 
;; --------------------------------------------------------------------
;; 
;; Author: Kaveh Yousefi
;; Date:   2026-12-15
;; 
;; Sources:
;;   [wikipedia:2025:atbash]
;;   The Wikipedia contributors, "Atbash - Wikipedia",
;;     December 14th, 2025
;;   URL: "https://en.wikipedia.org/wiki/Atbash"
;; 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Declaration of the type specifier operations.                -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun coding-table-p (candidate)
  "The ``coding-table'' type defines a mapping atwixen two character
   sets, either from plaintext symbols to cipher symbols, or vice versa,
   realized in a hash table's guise, the keys and values of which both
   assume ``standard-char'' objects."
  (declare (type T candidate))
  (the boolean
    (not (null
      (and
        (hash-table-p candidate)
        (loop
          for current-key
            of-type T
            being the hash-keys in (the hash-table candidate)
          using
            (hash-value current-value)
          always
            (and
              (typep current-key   'standard-char)
              (typep current-value 'standard-char))))))))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Declaration of the bespoke types.                            -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftype coding-table ()
  "The ``coding-table'' type defines a mapping from either a set of
   plaintext symbol to cipher character, or the athwart affiliation,
   realized in a hash table's guise, the keys and values of which both
   assume standard characters."
  '(satisfies coding-table-p))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Definition of the encoding and decoding tables.              -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(declaim (type fixnum       +CODING-TABLE-SIZE+))

(declaim (type coding-table *encoding-table*))
(declaim (type coding-table *decoding-table*))

;;; -------------------------------------------------------

(defconstant +CODING-TABLE-SIZE+ 52
  "The tally of entries comprising an encoder or decoder table, its
   accompt a confluency enumerating the 26 Latin majuscules and the
   equinumerant minuscular letters of the alphabet.")

(defparameter *encoding-table*
  (make-hash-table :size +CODING-TABLE-SIZE+ :test #'eql)
  "Maps the plaintext symbols to Atbash cipher characters.")

(defparameter *decoding-table*
  (make-hash-table :size +CODING-TABLE-SIZE+ :test #'eql)
  "Maps the Atbash cipher symbols to plaintext characters.")

;;; -------------------------------------------------------

(defun build-the-coding-tables ()
  "Populates the ``*encoding-table*'' and ``*deconding-table*'' entries
   and returns no value."
  (loop
    for plain-majuscule
      of-type standard-char
      across  "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    for plain-minuscule
      of-type standard-char
      =       (char-downcase plain-majuscule)
    and cipher-majuscule
      of-type standard-char
      across  "ZYXWVUTSRQPONMLKJIHGFEDCBA"
    for cipher-minuscule
      of-type standard-char
      =       (char-downcase cipher-majuscule)
    do
      (psetf
        (gethash plain-majuscule  *encoding-table*) cipher-majuscule
        (gethash cipher-majuscule *decoding-table*) plain-majuscule
        (gethash plain-minuscule  *encoding-table*) cipher-minuscule
        (gethash cipher-minuscule *decoding-table*) plain-minuscule))
  (values))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Implementation of the Atbash encoder.                        -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun atbash-encode-the-character (plain-symbol)
  "Returns the Atbash cipher symbol associated with the PLAIN-SYMBOL;
   or, upon its carency, responds with the PLAIN-SYMBOL itself."
  (declare (type character plain-symbol))
  (the character
    (nth-value 0
      (gethash plain-symbol *encoding-table* plain-symbol))))

;;; -------------------------------------------------------

(defun atbash-encode-the-string (plain-string)
  "Encodes the PLAIN-STRING and returns a fresh simple string
   comprehending the Atbash-encoded symbols."
  (declare (type string plain-string))
  (the simple-string
    (map 'simple-string #'atbash-encode-the-character plain-string)))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Implementation of the Atbash decoder.                        -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun atbash-decode-the-character (cipher-symbol)
  "Returns the plaintext symbol associated with the Atbash
   CIPHER-SYMBOL; or, upon its carency, responds with the CIPHER-SYMBOL
   itself."
  (declare (type character cipher-symbol))
  (the character
    (nth-value 0
      (gethash cipher-symbol *decoding-table* cipher-symbol))))

;;; -------------------------------------------------------

(defun atbash-decode-the-string (cipher-text)
  "Decodes the Atbash CIPHER-TEXT and returns a fresh simple string
   comprehending the plaintext symbols."
  (declare (type string cipher-text))
  (the simple-string
    (map 'simple-string #'atbash-decode-the-character cipher-text)))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Initialization of the Atbash encoder and decoder.            -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(build-the-coding-tables)




;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; -- Test cases.                                                  -- ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Encodes to: "Gsv hkziild rh z yvzfgrufo yriw.".
(atbash-encode-the-string "The sparrow is a beautiful bird.")

;;; -------------------------------------------------------

;; Decodes to: "The sparrow is a beautiful bird.".
(atbash-decode-the-string "Gsv hkziild rh z yvzfgrufo yriw.")
