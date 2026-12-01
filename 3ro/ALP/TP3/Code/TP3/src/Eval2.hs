module Eval2
  ( eval
  , Env
  )
where

import           AST
import           Monads
import qualified Data.Map.Strict               as M
import           Data.Maybe
import           Data.Strict.Tuple
import           Control.Monad                  ( liftM
                                                , ap
                                                )

-- Entornos
type Env = M.Map Variable Int

-- Entorno nulo
initEnv :: Env
initEnv = M.empty

-- Mónada estado, con manejo de errores
newtype StateError a =
  StateError { runStateError :: Env -> Either Error ( Pair a Env) }


-- Para calmar al GHC
instance Functor StateError where
  fmap = liftM

instance Applicative StateError where
  pure  = return
  (<*>) = ap

-- Ejercicio 2.a: Dar una instancia de Monad para StateError:
instance Monad StateError where
  return x = StateError (\s -> Right (x :!: s))
  m >>= f  = StateError (\s -> case runStateError m s of 
                              Left e           -> Left e
                              Right (v :!: s') -> runStateError (f v) s' 
                       )

-- Ejercicio 2.b: Dar una instancia de MonadError para StateError:
instance MonadError StateError where 
  throw e = StateError (\_ -> Left e)

-- Ejercicio 2.c: Dar una instancia de MonadState para StateError:
-- COMPLETAR
instance MonadState StateError where
  lookfor v = StateError (\s -> case M.lookup v s of
                                  Nothing -> Left UndefVar
                                  Just n  -> Right (n :!: s))
  update v i = StateError (\s -> Right (() :!: M.insert v i s))

  
-- Ejercicio 2.d: Implementar el evaluador utilizando la monada StateError.
-- Evalua un programa en el estado nulo
eval :: Comm -> Either Error Env
eval p = case (runStateError (stepCommStar p) initEnv) of 
              Left e          -> Left e 
              Right (a :!: e) -> Right e 

-- Evalua multiples pasos de un comando, hasta alcanzar un Skip
stepCommStar :: (MonadState m, MonadError m) => Comm -> m ()
stepCommStar Skip = return ()
stepCommStar c    = stepComm c >>= \c' -> stepCommStar c'

-- Evalua un paso de un comando
stepComm :: (MonadState m, MonadError m) => Comm -> m Comm
stepComm Skip                 = return Skip
stepComm (Let x e)            = do n <- evalExp e 
                                   update x n 
                                   return Skip
stepComm (Seq Skip c2)        = return c2
stepComm (Seq c1 c2)          = do c1' <- stepComm c1
                                   return (Seq c1' c2)
stepComm (IfThenElse b c1 c2) = do cond <- evalExp b
                                   if cond then return c1 else return c2
stepComm (Repeat b c) = return (IfThenElse b Skip (Seq c (Repeat b c)))

evalExp :: (MonadState m, MonadError m) => Exp a -> m a
evalExp (Const i)   = return i 
evalExp (Var x)     = do n <- lookfor x 
                         return n 
evalExp (UMinus a)  = do n <- evalExp a
                         return (-n)
evalExp (Plus a b)  = do n <- evalExp a
                         m <- evalExp b
                         return (n+m)
evalExp (Minus a b) = do n <- evalExp a 
                         m <- evalExp b 
                         return(n-m)
evalExp (Times a b) = do n <- evalExp a 
                         m <- evalExp b 
                         return (n*m)
evalExp (Div a b)   = do n <- evalExp a 
                         m <- evalExp b 
                         if m == 0 then throw DivByZero else return (n `div` m)
evalExp (VarDec x)  = do n <- lookfor x 
                         update x (n-1)
                         return (n-1)
evalExp (VarInc x)  = do n <- lookfor x 
                         update x (n+1) 
                         return (n+1)
evalExp BTrue   = return True 
evalExp BFalse  = return False
evalExp (Lt a b) = do n <- evalExp a
                      m <- evalExp b
                      return (n < m)
evalExp (Gt a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n > m)
evalExp (And a b) = do n <- evalExp a 
                       m <- evalExp b 
                       return (n && m)                     
evalExp (Or a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n || m)
evalExp (Not a) = do n <- evalExp a
                     return (not n) 
evalExp (Eq a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n == m)
evalExp (NEq a b) = do n <- evalExp a 
                       m <- evalExp b 
                       return (n /= m)