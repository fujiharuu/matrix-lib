module Math.Matrix where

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
