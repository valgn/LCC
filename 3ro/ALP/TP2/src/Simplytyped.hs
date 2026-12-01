module Simplytyped
  ( conversion
  ,    -- conversion a terminos localmente sin nombre
    eval
  ,          -- evaluador
    infer
  ,         -- inferidor de tipos
    quote          -- valores -> terminos
  )
where

import           Data.List
import           Data.Maybe
import           Prelude                 hiding ( (>>=) )
import           Text.PrettyPrint.HughesPJ      ( render )
import           PrettyPrinter
import           Common

-----------------------
-- conversion
-----------------------

conversionAux :: [String] -> LamTerm -> Term
conversionAux xs (LVar x) = case elemIndex x xs of 
                              Nothing -> Free (Global x)
                              (Just idx) -> Bound idx
conversionAux xs (LAbs x t lt) = Lam t (conversionAux (x:xs) lt)
conversionAux xs (LApp t1 t2) = (conversionAux xs t1) :@: (conversionAux xs t2)
conversionAux xs (LLet x t1 t2) = Let (conversionAux xs t1) (conversionAux (x:xs) t2)

conversionAux xs LZero    = Zero
conversionAux xs (LSuc t) = Suc (conversionAux xs t)
conversionAux xs (LRec t1 t2 t3) = Rec (conversionAux xs t1) (conversionAux xs t2) (conversionAux xs t3)

conversionAux xs LNil = Nil
conversionAux xs (LCons t1 t2) = Cons (conversionAux xs t1) (conversionAux xs t2)
conversionAux xs (LRecL t1 t2 t3) = RecL (conversionAux xs t1) (conversionAux xs t2) (conversionAux xs t3)

-- conversion a términos localmente sin nombres
conversion :: LamTerm -> Term
conversion t = conversionAux [] t


----------------------------
--- evaluador de términos
----------------------------

-- substituye una variable por un término en otro término
sub :: Int -> Term -> Term -> Term
sub i t (Bound j) | i == j    = t
sub _ _ (Bound j) | otherwise = Bound j
sub _ _ (Free n   )           = Free n
sub i t (u   :@: v)           = sub i t u :@: sub i t v
sub i t (Lam t'  u)           = Lam t' (sub (i + 1) t u)
sub i t (Let t1 t2)           = Let (sub i t t1) (sub (i+1) t t2)
sub i t Zero                  = Zero

sub i t (Suc t') = Suc (sub i t t')
sub i t (Rec t1 t2 t3) = Rec (sub i t t1) (sub i t t2) (sub i t t3)

sub i t Nil = Nil
sub i t (Cons t1 t2) = Cons (sub i t t1) (sub i t t2)
sub i t (RecL t1 t2 t3) = RecL (sub i t t1) (sub i t t2) (sub i t t3)

-- convierte un valor en el término equivalente
quote :: Value -> Term
quote (VLam t f) = Lam t f
quote (VNum NZero) = Zero
quote (VNum (NSuc n)) = Suc (quote (VNum n))
--  data ListVal = VNil | VCons NumVal ListVal deriving (Show, Eq)
quote (VList VNil) = Nil
quote (VList (VCons t ts)) = Cons (quote (VNum t)) (quote (VList ts))


-- evalúa un término en un entorno dado
-- type NameEnv v t = [(Name, (v, t))]
eval :: NameEnv Value Type -> Term -> Value
eval env (Free name) = case lookup name env of
                            Just (v, _) -> v
                            Nothing     -> error "Variable libre no encontrada en el entorno"
eval env (Lam t u)   = VLam t u
eval env (t1 :@: t2) = let v1 = eval env t1
                           v2 = eval env t2
                       in case v1 of
                            VLam t body -> eval env (sub 0 (quote v2) body)
                            _           -> error "Se intentó aplicar un término que no es función"
eval env (Let t1 t2) = let v1 = eval env t1
                       in eval env (sub 0 (quote v1) t2)
eval env Zero = VNum NZero
eval env (Suc t) = let v = eval env t 
                   in case v of 
                      VNum num -> VNum (NSuc num)
                      _        -> error "Error de tipo"
eval env (Rec t1 t2 t3) = 
    case eval env t3 of 
        VNum NZero    -> eval env t1
        VNum (NSuc n) -> let t' = quote (VNum n) 
                         in eval env ((t2 :@: (Rec t1 t2 t')) :@: t')
        _             -> error "Error de tipo"

eval env Nil = VList VNil
eval env (Cons t1 t2) = 
    let v1 = eval env t1
        v2 = eval env t2
    in case (v1, v2) of
        (VNum n, VList l) -> VList (VCons n l)
        _                 -> error "Error de tipo"
        

eval env (RecL t1 t2 t3) = 
    case eval env t3 of 
        VList VNil    -> eval env t1
        VList (VCons t ts) -> let t'  = quote (VNum t)
                                  ts' = quote (VList ts)
                         in eval env ((t2 :@: t') :@: (RecL t1 t2 ts'))
        _             -> error "Error de tipo"

----------------------
--- type checker
-----------------------

-- infiere el tipo de un término
infer :: NameEnv Value Type -> Term -> Either String Type
infer = infer' []

-- definiciones auxiliares
ret :: Type -> Either String Type
ret = Right

err :: String -> Either String Type
err = Left

(>>=)
  :: Either String Type -> (Type -> Either String Type) -> Either String Type
(>>=) v f = either Left f v
-- fcs. de error

matchError :: Type -> Type -> Either String Type
matchError t1 t2 =
  err
    $  "se esperaba "
    ++ render (printType t1)
    ++ ", pero "
    ++ render (printType t2)
    ++ " fue inferido."

notfunError :: Type -> Either String Type
notfunError t1 = err $ render (printType t1) ++ " no puede ser aplicado."

notfoundError :: Name -> Either String Type
notfoundError n = err $ show n ++ " no está definida."

-- infiere el tipo de un término a partir de un entorno local de variables y un entorno global
infer' :: Context -> NameEnv Value Type -> Term -> Either String Type
infer' c _ (Bound i) = ret (c !! i)
infer' _ e (Free  n) = case lookup n e of
  Nothing     -> notfoundError n
  Just (_, t) -> ret t
infer' c e (t :@: u) = infer' c e t >>= \tt -> infer' c e u >>= \tu ->
  case tt of
    FunT t1 t2 -> if (tu == t1) then ret t2 else matchError t1 tu
    _          -> notfunError tt
infer' c e (Lam t u) = infer' (t : c) e u >>= \tu -> ret $ FunT t tu

infer' c e (Let t u) = infer' c e t >>= \tt -> infer' (tt:c) e u >>= \tu -> ret tu

infer' c e Zero = ret NatT
infer' c e (Suc t) = infer' c e t >>= \tt -> 
  case tt of
    NatT -> ret NatT
    _    -> matchError NatT tt
infer' c e (Rec t1 t2 t3) = infer' c e t1 >>= \t1t -> infer' c e t2 >>= \t2t -> infer' c e t3 >>= \t3t ->
  case t3t of
    NatT -> case t2t of 
              FunT t' (FunT NatT t'') -> 
                  if t' == t1t && t'' == t1t then ret t1t 
                  else matchError (FunT t1t (FunT NatT t1t)) t2t
              _ -> matchError (FunT t1t (FunT NatT t1t)) t2t
    _    -> matchError NatT t3t

infer' c e Nil             = ret ListT
infer' c e (Cons t ts)     = infer' c e t >>= \tt -> infer' c e ts >>= \tst -> 
  case tt of 
    NatT -> case tst of 
              ListT -> ret ListT 
              _     -> matchError ListT tst
    _    -> matchError NatT tt 
 
infer' c e (RecL t1 t2 t3) = infer' c e t1 >>= \t1t -> infer' c e t2 >>= \t2t -> infer' c e t3 >>= \t3t ->
  case t3t of
    ListT -> case t2t of 
              FunT NatT (FunT t' t'') -> 
                  if t' == t1t && t'' == t1t then ret t1t 
                  else matchError (FunT NatT (FunT t1t t1t)) t2t
              _ -> matchError (FunT NatT (FunT t1t t1t)) t2t
    _    -> matchError ListT t3t

