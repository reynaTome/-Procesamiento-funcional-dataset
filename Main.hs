module Main where

import Pipeline
import Types   -- necesario para acceder a los campos de Stats

-- Función para imprimir estadísticas de forma legible
printStats :: Stats -> IO ()
printStats s = do
  putStrLn ("  Promedio (mean):      " ++ show (meanStat s))
  putStrLn ("  Mediana:              " ++ show (medianStat s))
  putStrLn ("  Mínimo (min):         " ++ show (minStat s))
  putStrLn ("  Máximo (max):         " ++ show (maxStat s))
  putStrLn ("  Desv. estándar (std): " ++ show (stdStat s))
  putStrLn ("  Suma total:           " ++ show (sumStat s))

main :: IO ()
main = do
  let l   = 20
      pad = '*'

  -- Carga y validación del dataset
  (records, totalRows) <- loadRecords "kdrama.csv"

  let validRows = length records
      discarded = totalRows - validRows

  putStrLn "=== CARGA Y VALIDACIÓN ==="
  putStrLn ("Total de filas:      " ++ show totalRows)
  putStrLn ("Filas válidas:       " ++ show validRows)
  putStrLn ("Filas descartadas:   " ++ show discarded)

  -- Procesamiento funcional
  let (statsYear, statsEps, examples) =
        processRecords records l pad

  -- Estadísticas NUM1
  putStrLn "\n=== ESTADÍSTICAS NUM1 (AÑO) ==="
  printStats statsYear

  -- Estadísticas NUM2
  putStrLn "\n=== ESTADÍSTICAS NUM2 (EPISODIOS) ==="
  printStats statsEps

  -- Ejemplos de transformación de texto
  putStrLn "\n=== EJEMPLOS TEXTO TRANSFORMADO ==="
  mapM_ print examples

