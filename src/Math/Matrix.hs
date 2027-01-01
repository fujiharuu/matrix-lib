module Math.Matrix
    ( Matrix
    , rows
    , cols
    , dims
    , scale
    , generate
    , transpose
    ) where

import Control.Monad (replicateM)
import qualified Data.List as List
import System.Random (randomRIO)

type Matrix = [[Int]]

rows :: Matrix -> Int
rows = length

cols :: Matrix -> Int
cols [] = 0
cols (row : _) = length row

dims :: Matrix -> Maybe [Int]
dims mx =
  if all fits mx
    then Just [rows mx, width]
    else Nothing
  where
    width = cols mx
    fits row = length row == width

scale :: Int -> Matrix -> Matrix
scale factor = map (map (* factor))

generate :: (Int, Int) -> (Int, Int) -> IO Matrix
generate (n, m) (lo, hi)
  | n < 0 || m < 0 = fail "Matrix dimensions must be non-negative"
  | lo > hi = fail "Invalid random range"
  | otherwise = replicateM n (replicateM m (randomRIO (lo, hi)))

transpose :: Matrix -> Maybe Matrix
transpose mx =
  case dims mx of
    Nothing -> Nothing
    Just _ -> Just (List.transpose mx)
