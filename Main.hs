module Main where

import Pipeline
import Types

formatStats :: String -> Stats -> String
formatStats title s =
  title ++ "\n"
  ++ "meanStat = " ++ show (meanStat s) ++ "\n"
  ++ "minStat  = " ++ show (minStat s) ++ "\n"
  ++ "maxStat  = " ++ show (maxStat s) ++ "\n\n"

main :: IO ()
main = do
  let l   = 20
      pad = '*'

  (records, totalRows) <- loadRecords "kdrama.csv"

  let validRows = length records
      discarded = totalRows - validRows

  putStrLn "=== CARGA Y VALIDACIÓN ==="
  putStrLn ("Total de filas: " ++ show totalRows)
  putStrLn ("Filas válidas: " ++ show validRows)
  putStrLn ("Filas descartadas: " ++ show discarded)

  let (statsYear, statsEps, examples) =
        processRecords records l pad

  putStrLn "\n=== ESTADÍSTICAS NUM1 (AÑO) ==="
  print statsYear

  putStrLn "\n=== ESTADÍSTICAS NUM2 (EPISODIOS) ==="
  print statsEps

  putStrLn "\n=== EJEMPLOS TEXTO TRANSFORMADO ==="
  mapM_ print examples

  -- ======= ARCHIVO DE SALIDA =======

  let fileContent =
        "RESULTADOS DEL DATASET K-DRAMA\n\n"
        ++ formatStats "NUM1 (Year of release)" statsYear
        ++ formatStats "NUM2 (Number of episodes)" statsEps
        ++ "Parametros de transformacion:\n"
        ++ "L = " ++ show l ++ "\n"
        ++ "PAD_CHAR = '" ++ [pad] ++ "'\n\n"
        ++ "Ejemplos de transformacion:\n"
        ++ unlines examples

  writeFile "results.txt" fileContent

  putStrLn "\nArchivo results.txt generado correctamente."
