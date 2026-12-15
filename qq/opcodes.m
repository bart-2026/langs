global enumdata [0:]ichar opndnames=
                            !   PCL1        PCL2
    (cnone=0,   $),
    (cstatic,   $),         ! m Symbol      varptr = address of static variable
    (cframe,    $),         ! f Symbol      offset = offset of stack frame var
    (cproc,     $),         ! p Symbol      labelref = address of kprocent instr for proc
    (cdllproc,  $),         ! x Int         index = index into dllproc table

    (cgenfield, $),         ! g Symbol      index = index into genfieldtable

    (clabel,    $),         ! l labelref*   labelref = addr of pcl instr, displayed as pc index
!                                           (* will be label index until end of codegen)
    (cint,      $),         ! i
    (creal,     $),         ! r
    (cstring,   $),         ! s String*n    objptr = address of static Object with string
    (ctype,     $),         ! t Int         Typecode
    (csymbol,   $),         ! d Symbol      Symbol
    (coperator, $),         ! o Int         Operator
    (cmaths,    $),         ! m Int         Mathsop
    (chost,     $),         ! h Int         Host index

    (clast,     "?")
end

!these aliases are used so that the enum table is tidier
const p = cproc
const m = cstatic
const f = cframe
const l = clabel
const x = cdllproc
const g = cgenfield
const i = cint
const r = creal
const s = cstring
const t = ctype
const d = csymbol
const o = coperator
const y = cmaths
const h = chost

! This is stack-based. Top of stack is Z, below that is Y, and then X
! Any mention of X/Y/Z means those are assumed to be popped from the stack
! Assigning to Z' means a new value is pushed
! Something like Z' := -Z notionally pops Z and pushes a new Z', in practice
! Z is modified in-place

global enumdata  [0:]ichar pclnames, [0:]byte pclopnd, [0:]u32 pclattrs =
    (knop = 0,  $,  0, '    '),   ! simple nop
    (kskip,     $,  0, '    '),   ! ignore on pcl listing

    (kprocdef,  $,  d, '    '),   ! 
    (kprocent,  $,  0, 'n   '),   ! n=number of locals; 
    (kprocend,  $,  0, '    '),  
    (kendmod,   $,  0, '    '),
    (kcomment,  $,  0, '    '),
                                   
    (kpushm,    $,  m, '    '),   ! Push v
    (kpushf,    $,  f, '    '),   ! Push v
    (kpushmref, $,  m, '    '),   ! push &v
    (kpushfref, $,  f, '    '),   ! push &v
    (kpushlab,  $,  l, '    '),   ! push L
    (kpopm,     $,  m, '    '),   ! v := Z
    (kpopf,     $,  f, '    '),   ! v := Z

    (kpushci,   $,  i, '    '),   ! Push i
    (kpushvoid, $,  0, '    '),   ! Push void 
    (kpushret,  $,  0, '    '),   ! Push empty slot for return value
    (kpushnil,  $,  0, '    '),   ! Push nil (ref void)
    (kpushcr,   $,  r, '    '),   ! Push r

    (kpushcs,   $,  s, '    '),   ! Push constant string object

    (kpushtype, $,  t, '    '),   ! Push type constant
    (kpushopc,  $,  o, '    '),   ! Push operator constant
    (kpushsym,  $,  d, '    '),   ! Push symbol reference

    (kpushptr,  $,  0, '    '),   ! Z' := Z^
    (kpopptr,   $,  0, '    '),   ! Z^ := Y

    (kzpopm,    $,  m, '    '),   ! v := Z; don't free v first (static should be zeroed)
    (kzpopf,    $,  f, '    '),   ! v := Z; don't free v first

    (kdupl,     $,  0, '    '),   ! (Z',Y') := (share(Z), Z)
    (kcopy,     $,  0, '    '),   ! Z' := deepcopy(Z)
    (kswap,     $,  0, '    '),   ! swap(Z^, Y^)

    (kconvrefp, $,  0, '    '),   ! Change ref in Z to refpacked

    (kjump,     $,  l, '    '),   ! Jump to L
    (kjumpptr,  $,  0, '    '),   ! Jump to Z

    (kjumpt,    $,  l, '    '),   ! Jump to L when Z is true
    (kjumpf,    $,  l, '    '),   ! Jump to L when Z is false

    (kjumpeq,   $,  l, '    '),   ! Jump to L when Y = Z
    (kjumpne,   $,  l, '    '),   ! Jump to L when Y <> Z
    (kjumplt,   $,  l, '    '),   ! Jump to L when Y < Z
    (kjumple,   $,  l, '    '),   ! Jump to L when Y <= Z
    (kjumpge,   $,  l, '    '),   ! Jump to L when Y >= Z
    (kjumpgt,   $,  l, '    '),   ! Jump to L when Y > Z

    (kwheneq,   $,  l, '    '),   ! Y = Z:  pop both, jump to L
                                  ! Y <> Z: pop Z only, step to next

    (kwhenne,   $,  l, '    '),   ! Y <> Z:  pop Z only, jump to L
                                  ! Y = Z:   pop both, step to next

    (kjumplab,  $,  l, '    '),   ! Jumptable entry

!   (kswitch,   $,  l, 'xy  '),   ! Jumptable has y-x+1 entries
    (kswitch,   $,  0, 'xy  '),   ! Jumptable has y-x+1 entries

    (ktom,      $,  l, '    '),   ! --v; jump to l when v<>0 in next op
    (ktof,      $,  l, '    '),   ! --v; jump to l when v<>0 in next op

    (kformci,   $,  l, '    '),   ! ++v; jump to l when v<=i in next 2 ops: pushm/pushci
    (kforfci,   $,  l, '    '),   ! ++v; jump to l when v<=i in next 2 ops: pushm/pushci

    (kformm,    $,  l, '    '),   ! ++v; jump to l when v<=v in next 2 ops
    (kforff,    $,  l, '    '),   ! ++v; jump to l when v<=v in next 2 ops

    (kcallproc, $,  p, 'n   '),   ! Call &A; n is no. args
    (kcallptr,  $,  0, 'n   '),   ! Call X^; n is no. of params supplied; x is stack adjust
    (kretproc,  $,  0, 'nx  '),   ! n/x are params/locls to free; Return from proc
    (kretfn,    $,  0, 'nxy '),   ! n/x are params/locals to free; y=retval offset in caller; ret from fn
!   (kpopret,   $,  i, '    '),   ! pop stack to caller's return slot; i = offset

    (kmodcall,  $,  d, '    '),   ! 
    (kmodret,   $,  0, '    '),   ! 

    (kcalldll,  $,  x, 'n   '),   ! Call dll function d (sysmbol); n=nargs

    (kcallhost, $,  h, '    '),   ! Call Q host function h (Host index)

    (kstop,     $,  0, 'n   '),   ! Stop program with stopcode Z; n=1 to stop runproc instead

    (kmakelist, $,  0, 'xy  '),   ! x items on stack; make list with lwb y
    (kmakevrec, $,  0, 'xu  '),   ! x items on stack; make record of type u
    (kmakeax,   $,  0, 'xyuv'),   ! x items on stack; make array with lwb y, type u and elemtype v
    (kmakebits, $,  0, 'xyuv'),   ! x items on stack; make bits with lwb y, type u and elemtype v
    (kmaketrec, $,  0, 'xu  '),   ! x items on stack; make struct with type u
    (kmakeset,  $,  0, 'x   '),   ! x items on stack; make set
    (kmakerang, $,  0, '    '),   ! 2 items on stack; make range
    (kmakedict, $,  0, 'x   '),   ! x*2 items on stack (x key:val items); make dict
    (kmakedec,  $,  0, '    '),   ! Turn string on stack to decimal number

    (kincrptr,  $,  0, 'x   '),   ! Z^ +:= x
    (kincrtom,  $,  m, 'x   '),   ! v +:= x
    (kincrtof,  $,  f, 'x   '),   ! v +:= x
    (kloadincr, $,  0, 'x   '),   ! T := Z^; Z^ +:= x; Z' := T
    (kincrload, $,  0, 'x   '),   ! Z^ +:= x; Z' := Z^

    (kneg,      $,  0, '    '),   ! Z':= -Z
    (kabs,      $,  0, '    '),   ! Z' := abs Z
    (knotl,     $,  0, '    '),   ! Z' := not Z
    (kinot,     $,  0, '    '),   ! Z' := inot Z
    (kistruel,  $,  0, '    '),   ! Z' := istrue Z
    (kasc,      $,  0, '    '),   ! Z' := asc(Z)
    (kchr,      $,  0, '    '),   ! Z' := chr(Z)
    (ksqr,      $,  0, '    '),   ! Z' := Z*Z
    (ksqrt,     $,  0, '    '),   ! Z' := sqrt(Z)

    (kmaths,    $,  y, '    '),   ! Z' := op(Z)
    (kmaths2,   $,  y, '    '),   ! Z' := op(Y, Z)

    (kunaryto,  $,  o, '    '),   ! Z^ op:= Z
    (knotlto,   $,  0, '    '),   ! Z^ not:= Z

    (klen,      $,  0, '    '),   ! Z' := Z.len
    (klwb,      $,  0, '    '),   ! Z' := Z.lwb
    (kupb,      $,  0, '    '),   ! Z' := Z.upb
    (kbounds,   $,  0, 'n   '),   ! Z' := Z.bounds; n=1: one range value; n=2: two dims
    (kbytesize, $,  0, '    '),   ! Z' := Z.bytesize
    (kodd,      $,  0, '    '),   ! Z' := Z.odd
    (keven,     $,  0, '    '),   ! Z' := Z.even

    (ktype,     $,  0, 'n   '),   ! Z' := n=0/1/2 = basetype/elemtype
    (kdictsize, $,  0, '    '),   ! Z' := Z.dictsize
    (kisfound,  $,  0, '    '),   ! Z' := Z.isfound
    (kminval,   $,  0, '    '),   ! Z' := Z.minvalue
    (kmaxval,   $,  0, '    '),   ! Z' := Z.maxvalue

    (kistype,   $,  t, '    '),   ! Z' := Z.type/etc = t
    (kisvoid,   $,  0, 'n   '),   ! Z' := Z.isvoid (n=0) or not Z.isdef (n=1)
    (kconvert,  $,  t, '    '),   ! Z' := t(Z)
    (ktypepun,  $,  t, '    '),   ! Z' := t@(Z)

    (kadd,      $,  0, '    '),   ! Z' := Y + Z
    (ksub,      $,  0, '    '),   ! Z' := Y - Z
    (kmul,      $,  0, '    '),   ! Z' := Y * Z
    (kdiv,      $,  0, '    '),   ! Z' := Y / Z
    (kidiv,     $,  0, '    '),   ! Z' := Y % Z
    (kirem,     $,  0, '    '),   ! Z' := Y rem Z
    (kidivrem,  $,  0, '    '),   ! (Y', Z') := Y divrem Z
    (kiand,     $,  0, '    '),   ! Z' := Y iand Z
    (kior,      $,  0, '    '),   ! Z' := Y ior Z
    (kixor,     $,  0, '    '),   ! Z' := Y ixor Z
    (kshl,      $,  0, '    '),   ! Z' := Y << Z
    (kshr,      $,  0, '    '),   ! Z' := Y >> Z
    (kin,       $,  0, 'n   '),   ! Z' := Y in Z (n=0) or Y not in Z (n=1)
    (kinx,      $,  0, '    '),   ! Z' := Y inx Z
    (kcmp,      $,  0, 'c   '),   ! Z' := Y c Z
    (kmin,      $,  0, '    '),   ! Z' := min(Y, Z)
    (kmax,      $,  0, '    '),   ! Z' := max(Y, Z)
    (kconcat,   $,  0, '    '),   ! Z' := concat(Y, Z) or Y && Z
    (kappend,   $,  0, '    '),   ! Z' := append(Y, Z) or Y & Z
    (ksame,     $,  0, '    '),   ! Z' := Y == Z

    (kpower,    $,  0, '    '),   ! Z' := Y ** Z

!   (kbinto,    $,  b, '    '),   ! Z^ op:= Y

    (kaddto,    $,  0, '    '),   ! Z^ +:= Y
    (ksubto,    $,  0, '    '),   ! Z^ -:= Y
    (kmulto,    $,  0, '    '),   ! Z^ 8:= Y
    (kdivto,    $,  0, '    '),   ! Z^ /:= Y
    (kiandto,   $,  0, '    '),   ! Z^ iand:= Y
    (kiorto,    $,  0, '    '),   ! Z^ ior:= Y
    (kixorto,   $,  0, '    '),   ! Z^ ixor:= Y
    (kminto,    $,  0, '    '),   ! Z^ min:= Y
    (kmaxto,    $,  0, '    '),   ! Z^ max:= Y
    (kshlto,    $,  0, '    '),   ! Z^ <<:= Y
    (kshrto,    $,  0, '    '),   ! Z^ >>:= Y

    (kandlto,   $,  0, '    '),   ! Y^ and:= Z
    (korlto,    $,  0, '    '),   ! Y^ or:= Z
    (kconcatto, $,  0, '    '),   ! Y^ concat:= Z or Y^ &&:= Z
    (kappendto, $,  0, '    '),   ! Y^ append:= Z or Y^ &:= Z
!   (kshlto,    $,  0, '    '),   ! Y^ <<:= Z
!   (kshrto,    $,  0, '    '),   ! Y^ >>:= Z

    (kdot,      $,  g, '    '),   ! Z' := Z.g
    (kpopdot,   $,  g, '    '),   ! Z.g := Y
    (kdotref,   $,  g, '    '),   ! Z' := &Z.g

    (kindex,    $,  0, '    '),   ! Z' := Y[Z]
    (kpopix,    $,  0, '    '),   ! Z' := Y[Z]:=X
    (kindexref, $,  0, '    '),   ! Z' := &Y[Z]

    (kkeyindex, $,  0, '    '),   ! Z' := X{Y, Z}
    (kpopkeyix, $,  0, '    '),   ! Y{Z} := X
    (kkeyixref, $,  0, '    '),   ! Z' := &X{Y, Z}

    (kdotix,    $,  0, '    '),   ! Z' := Y.[Z]
    (kpopdotix, $,  0, '    '),   ! Y.[Z] := X
    (kdotixref, $,  0, '    '),   ! Z' := &Y.[Z]

    (kexpand,   $,  0, 'n   '),   ! Z' := Expand Z into n objects are needed
    (kunshare,  $,  0, 'n   '),   ! Unshare and pop A var values on stack
    (kaddsp,    $,  i, '    '),   ! SP+:=A; note: positive A will push, negative will pop

    (kpushtry,  $,  l, 'xy  '),   ! Push try/except into; label/except code/no. exceptions
    (kraise,    $,  0, 'x   '),   ! Raise exception Z
    (kmap,      $,  0, '    '),   ! Z' := map(Y, Z)

    (kexcept,   $,  0, '    '),   ! Reentry point after internal exception


!Special combination codes

    (kpushfff,  $,  f, '    '),   ! 
    (kpushff,   $,  f, '    '),   ! 
    (kpushmm,   $,  m, '    '),   ! 
!   (kpushfm,   $,  0, '    '),   ! 
!   (kpushmf,   $,  0, '    '),   ! 

    (kpushmci,  $,  m, '    '),   ! 
    (kpushfci,  $,  f, '    '),   ! 
    (kpushvd2,  $,  0, '    '),   ! 

    (kretfn0,   $,  0, '    '),   ! 
    (kretfn1,   $,  0, '    '),   ! 

    (kmoveff,   $,  f, '    '),   ! 
!   (kmovemm,   $,  m, '    '),   ! 
!   (kmovefm,   $,  f, '    '),   ! 
!   (kmovemf,   $,  m, '    '),   ! 
!   (kzmoveff,  $,  f, '    '),   ! 

    (kmovefci,  $,  i, '    '),   ! 
    (kmovemci,  $,  i, '    '),   ! 
!   (kzmovefci, $,  0, '    '),   ! 

    (kjmpeqfci, $,  f, '    '),   ! 
    (kjmpnefci, $,  f, '    '),   ! 
    (kjmpltfci, $,  f, '    '),   ! 
    (kjmplefci, $,  f, '    '),   ! 
    (kjmpgefci, $,  f, '    '),   ! 
    (kjmpgtfci, $,  f, '    '),   ! 

    (kjmpeqff,  $,  f, '    '),   ! 
    (kjmpneff,  $,  f, '    '),   ! 
    (kjmpltff,  $,  f, '    '),   ! 
    (kjmpleff,  $,  f, '    '),   ! 
    (kjmpgeff,  $,  f, '    '),   ! 
    (kjmpgtff,  $,  f, '    '),   ! 

    (kaddfci,   $,  f, '    '),   ! 
    (ksubfci,   $,  f, '    '),   ! 
    (kshlfci,   $,  f, '    '),   ! 
    (kshrfci,   $,  f, '    '),   ! 

    (kaddff,    $,  f, '    '),   ! 
    (ksubff,    $,  f, '    '),   ! 
    (kmulff,    $,  f, '    '),   ! 

    (kaddci,    $,  i, '    '),   ! 
    (ksubci,    $,  i, '    '),   ! 

    (kiandci,   $,  i, '    '),   ! 
    (kixorci,   $,  i, '    '),   ! 
    (kshlci,    $,  i, '    '),   ! 
    (kshrci,    $,  i, '    '),   ! 

    (kminci,    $,  i, '    '),   ! 
    (kmaxci,    $,  i, '    '),   ! 

    (kaddtoff,  $,  f, '    '),   ! 
    (ksubtoff,  $,  f, '    '),   ! 
    (kshltoff,  $,  f, '    '),   ! 
    (kshrtoff,  $,  f, '    '),   ! 

    (kaddtofci, $,  i, '    '),   ! 
    (ksubtofci, $,  f, '    '),   ! 
    (kshltofci, $,  f, '    '),   ! 
    (kshrtofci, $,  f, '    '),   ! 

    (kaddtof,   $,  f, '    '),   ! 
    (ksqrf,     $,  f, '    '),   ! 
    (ksqrtf,    $,  f, '    '),   ! 

    (kindexmf,  $,  m, '    '),   ! 
    (kindexff,  $,  f, '    '),   ! 
    (kpopixff,  $,  f, '    '),   ! 

    (kswitchf,  $,  f, '    '),   ! 
    (kpushptrm, $,  m, '    '),   ! 
    (kpushptrf, $,  f, '    '),   ! 
    (kchrf,     $,  f, '    '),   ! 

    (kpushipm,  $,  0, '    '),   ! 
    (kpushipf,  $,  0, '    '),   ! 
    (kpopipm,   $,  0, '    '),   ! 
    (kpopipf,   $,  0, '    '),   ! 

    (kupbm,     $,  m, '    '),   ! 
    (kupbf,     $,  f, '    '),   ! 
    (klenf,     $,  f, '    '),   ! 

    (kstoref,   $,  f, '    '),   ! 
    (kdotf,     $,  f, '    '),   ! Z' := A.g
    (kdotreff,  $,  f, '    '),   ! Z' := &A.g

    (kwheneqci, $,  i, '    '),   ! 
    (kwhenneci, $,  i, '    '),   ! 

    (klastpcl,  $,  0, '    ')
end

global type pcl = ref pclrec

global record pclrec =
    ref label labaddr
    byte opcode
    byte n                      ! n     nargs/etc
    byte xxmode                 ! t     0/void, or optional type annotation info, or pushas code
    byte flags: (
            haslabel:1,         ! 1 when this instr is referenced as a label
            isaux:1,
            SKIPJUMP:4,
            dummybit:1)

    union
        struct
            i16 x, y            ! x y   Misc
        end
        i32 xy
    end

    union                       ! Main operand codes
        symbol  def             ! d v p
        i64     value           ! i
        u64     uvalue          ! w
        r64     xvalue          ! r
        ichar   svalue          ! s
        int     labelno         ! l
        int     index           ! g
        pcl     labelref        ! l
        i64     offset          !
        object  objptr          ! z
        i64     typecode        ! z
        byte    mathscode       ! m     for kmaths/2: mm_sin etc
        byte    pclop           ! o     for (+) etc
        byte    bintoindex      ! b     index into bintotable
        i64     hostindex       ! x     
        variant varptr          !
        struct
            i32 usertag         ! u     !these attributes overlap main operand
            i32 usertag2        ! v
        end
    end
    u32 length                  ! for .svalue
    u32 pos:(lineno:24, fileno:8)
end

