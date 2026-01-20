module Pipeline
  ( loadRecords
  , processRecords
  ) where

import Types
import Stats
import TextTransform
import Text.Read (readMaybe)
import Data.Char (isSpace)
import Text.CSV (parseCSVFromFile)

-- ---------- Validaciones ----------

isNonEmptyText :: String -> Bool
isNonEmptyText s = not (all isSpace s)

toDouble :: String -> Maybe Double
toDouble = readMaybe

-- ---------- Parseo correcto del CSV ----------
-- Columnas reales:
-- 0 -> Name
-- 2 -> Year of release
-- 5 -> Number of Episodes

parseRecord :: [String] -> Maybe Record
parseRecord fields =
  case fields of
    (n : _ : y : _ : _ : e : _) -> do
      y' <- toDouble y
      e' <- toDouble e
      if isNonEmptyText n
         then Just (Record n y' e')
         else Nothing
    _ -> Nothing

-- ---------- Carga del CSV (con parser real) ----------

loadRecords :: FilePath -> IO ([Record], Int)
loadRecords path = do
  result <- parseCSVFromFile path
  case result of
    Left _ -> return ([], 0)
    Right rows ->
      let dataRows = tail rows
          parsed   = map parseRecord dataRows
          valid    = [r | Just r <- parsed]
      in return (valid, length dataRows)

-- ---------- Pipeline funcional ----------

processRecords :: [Record] -> Int -> Char -> (Stats, Stats, [String])
processRecords records l pad =
  let years = map year records
      eps   = map episodes records

      statsYear = computeStats years
      statsEps  = computeStats eps

      texts =
        map (\r -> transformText (name r) l pad) records

  in (statsYear, statsEps, take 3 texts)
