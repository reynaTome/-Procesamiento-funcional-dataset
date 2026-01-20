module Stats (computeStats) where

import Types
import Data.List (sort)
import Data.Foldable (foldl')

computeStats :: [Double] -> Stats
computeStats xs =
  let n = fromIntegral (length xs)

      total = foldl' (\acc x -> acc + x) 0 xs
      meanVal = total / n

      variance =
        foldl' (\acc x -> acc + (x - meanVal)^2) 0 xs / n

      stdVal = sqrt variance

      sorted = sort xs
      medianVal =
        if odd (length xs)
        then sorted !! (length xs `div` 2)
        else let i = length xs `div` 2
             in (sorted !! (i - 1) + sorted !! i) / 2

      minVal = foldl' (\a b -> if a < b then a else b) (head xs) xs
      maxVal = foldl' (\a b -> if a > b then a else b) (head xs) xs

  in Stats total meanVal stdVal medianVal minVal maxVal
