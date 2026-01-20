module Types where

-- Registro que representa una fila válida del dataset
data Record = Record
  { name     :: String   -- TEXT
  , year     :: Double   -- NUM1 (Year of release)
  , episodes :: Double  -- NUM2 (Number of Episodes)
  } deriving (Show)

-- Registro para estadísticas descriptivas
data Stats = Stats
  { sumStat    :: Double
  , meanStat   :: Double
  , stdStat    :: Double
  , medianStat :: Double
  , minStat    :: Double
  , maxStat    :: Double
  } deriving (Show)
