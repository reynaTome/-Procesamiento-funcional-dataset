module TextTransform (transformText) where

import Data.Char (toUpper)

transformText :: String -> Int -> Char -> String
transformText txt l padChar =
  let upper    = map toUpper txt
      cleaned = unwords (words upper)
      len     = length cleaned
  in if len > l
     then take l cleaned
     else cleaned ++ replicate (l - len) padChar

