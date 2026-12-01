module Eval3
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

-- Ejercicio 3.a: Proponer una nueva mónada que
-- lleve una traza de ejecución (además de manejar errores y estado)
-- y dar su instancia de mónada. Llamarla StateErrorTrace.
newtype StateErrorTrace a =
  StateErrorTrace { runStateErrorTrace :: Env -> Either Error (Pair (Pair a Env) Trace) }

-- Para calmar al GHC
instance Functor StateErrorTrace where
  fmap = liftM

instance Applicative StateErrorTrace where
  pure  = return
  (<*>) = ap

instance Monad StateErrorTrace where
  return x = StateErrorTrace (\s -> Right ((x :!: s) :!: ""))
  m >>= f  = StateErrorTrace (\s -> case runStateErrorTrace m s of
                                      Left e -> Left e
                                      Right ((v :!: s') :!: t) ->
                                        case runStateErrorTrace (f v) s' of
                                          Left e -> Left e
                                          Right ((v' :!: s'') :!: t') ->
                                            Right ((v' :!: s'') :!: (t ++ t')))

-- Ejercicio 3.c: Dar una instancia de MonadTrace para StateErrorTrace.
instance MonadTrace StateErrorTrace where
  updateTrace t = StateErrorTrace (\s -> Right ((() :!: s) :!: t))

-- Ejercicio 3.d: Dar una instancia de MonadError para StateErrorTrace.
instance MonadError StateErrorTrace where
  throw e = StateErrorTrace (\_ -> Left e)

-- Ejercicio 3.e: Dar una instancia de MonadState para StateErrorTrace.
instance MonadState StateErrorTrace where
  lookfor v = StateErrorTrace (\s -> case M.lookup v s of
                                       Nothing -> Left UndefVar
                                       Just n  -> Right ((n :!: s) :!: ""))
  update v i = StateErrorTrace (\s -> Right ((() :!: M.insert v i s) :!: ""))

-- Ejercicio 3.f: Implementar el evaluador utilizando la mónada StateErrorTrace.
-- Evalúa un programa en el estado nulo
eval :: Comm -> Either Error (Env, Trace)
eval c = case runStateErrorTrace (stepCommStar c) initEnv of
           Left e                  -> Left e
           Right ((_ :!: e) :!: t) -> Right (e, t)

-- Evalúa múltiples pasos de un comando, hasta alcanzar un Skip
stepCommStar :: (MonadState m, MonadError m, MonadTrace m) => Comm -> m ()
stepCommStar Skip = return ()
stepCommStar c    = stepComm c >>= \c' -> stepCommStar c'

-- Evalúa un paso de un comando
stepComm :: (MonadState m, MonadError m, MonadTrace m) => Comm -> m Comm
stepComm Skip                 = return Skip
stepComm (Let x e)            = do n <- evalExp e
                                   update x n
                                   updateTrace ("Let " ++ x ++ " " ++ show n ++ " ")
                                   return Skip
stepComm (Seq Skip c2)        = return c2
stepComm (Seq c1 c2)          = do c1' <- stepComm c1
                                   return (Seq c1' c2)
stepComm (IfThenElse b c1 c2) = do cond <- evalExp b
                                   if cond then return c1 else return c2
stepComm (Repeat b c) = return (IfThenElse b Skip (Seq c (Repeat b c)))

-- Evalúa una expresión
evalExp :: (MonadState m, MonadError m, MonadTrace m) => Exp a -> m a
evalExp (Const i)   = return i
evalExp (Var x)     = lookfor x
evalExp (UMinus a)  = do n <- evalExp a
                         return (-n)
evalExp (Plus a b)  = do n <- evalExp a
                         m <- evalExp b
                         return (n + m)
evalExp (Minus a b) = do n <- evalExp a
                         m <- evalExp b
                         return (n - m)
evalExp (Times a b) = do n <- evalExp a
                         m <- evalExp b
                         return (n * m)
evalExp (Div a b)   = do n <- evalExp a
                         m <- evalExp b
                         if m == 0 then throw DivByZero else return (n `div` m)
evalExp (VarDec x)  = do n <- lookfor x
                         update x (n - 1)
                         updateTrace ("Let " ++ x ++ " " ++ show (n - 1) ++ " ")
                         return (n - 1)
evalExp (VarInc x)  = do n <- lookfor x
                         update x (n + 1)
                         updateTrace ("Let " ++ x ++ " " ++ show (n + 1) ++ " ")
                         return (n + 1)
evalExp BTrue       = return True
evalExp BFalse      = return False
evalExp (Lt a b)    = do n <- evalExp a
                         m <- evalExp b
                         return (n < m)
evalExp (Gt a b)    = do n <- evalExp a
                         m <- evalExp b
                         return (n > m)
evalExp (And a b)   = do n <- evalExp a
                         m <- evalExp b
                         return (n && m)
evalExp (Or a b)    = do n <- evalExp a
                         m <- evalExp b
                         return (n || m)
evalExp (Not a)     = do n <- evalExp a
                         return (not n)
evalExp (Eq a b)    = do n <- evalExp a
                         m <- evalExp b
                         return (n == m)
evalExp (NEq a b)   = do n <- evalExp a
                         m <- evalExp b
                         return (n /= m)