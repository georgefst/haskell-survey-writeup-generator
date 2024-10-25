{-# LANGUAGE OverloadedStrings #-}

import System.FilePath ((</>))

import qualified Control.Monad as Monad
import qualified Data.Aeson as Aeson
import qualified Data.Aeson.Encode.Pretty as Aeson
import qualified Data.Bool as Bool
import qualified Data.ByteString.Lazy as LazyByteString
import qualified Data.Csv as Csv
import qualified Data.List as List
import qualified Data.Map as Map
import qualified Data.Ord as Ord
import qualified Data.Set as Set
import qualified Data.Text as Text
import qualified Data.Time as Time
import qualified Data.Vector as Vector
import qualified HW_Answer as Answer
import qualified HW_Bag as Bag
import qualified HW_Choice as Choice
import qualified HW_Other as Other
import qualified HW_Question as Question
import qualified HW_Response as Response
import qualified HW_Section as Section
import qualified HW_Singleton as Singleton
import qualified HW_Survey as Survey
import qualified HW_Timestamp as Timestamp
import qualified Lucid
import qualified Numeric.Natural as Natural
import qualified System.Directory as Directory
import qualified Text.Printf as Printf

main :: IO ()
main = do
  let input = "input" :: FilePath
  let output = "output" :: FilePath

  putStrLn "Getting responses ..."
  entries <- Directory.listDirectory input
  responses <- fmap Vector.fromList . Monad.forM entries $ \ entry -> do
    let path = input </> entry
    putStrLn $ "- " <> path
    contents <- LazyByteString.readFile path
    either fail pure $ Aeson.eitherDecode contents

  putStrLn "Generating JSON ..."
  LazyByteString.writeFile (output </> "2021-state-of-haskell-survey-results.json")
    $ Aeson.encodePretty responses

  putStrLn "Generating CSV ..."
  LazyByteString.writeFile (output </> "2021-state-of-haskell-survey-results.csv")
    . Csv.encodeDefaultOrderedByName
    $ Vector.toList responses

  putStrLn "Generating HTML ..."
  LazyByteString.writeFile (output </> "2021-state-of-haskell-survey-results.html")
    . LazyByteString.concatMap (\ x -> LazyByteString.pack $ if x == 0x3c then [0x0a, x] else [x])
    . Lucid.renderBS
    $ makeHtml responses

  putStrLn "Done!"

makeHtml :: Vector.Vector Response.Response -> Lucid.Html ()
makeHtml responses = Lucid.doctypehtml_ $ do
  Lucid.head_ $ do
    Lucid.meta_ [Lucid.charset_ "utf-8"]
    Lucid.title_ "2021 State of Haskell Survey Results"
    Lucid.style_ $ Text.unwords
      [ ".row { position: relative; }"
      , ".row:hover { background: #cbc9e2; }"
      , ".bar { height: 100%; left: 0; max-width: 100%; position: absolute; top: 0; }"
      , ".purple { background: #9e9ac8; }"
      , ".blue { background: #67a9cf; }"
      , ".red { background: #ef8a62; }"
      , ".percent, .count, .choice { display: inline-block; position: relative; }"
      , ".percent, .count { text-align: right; width: 3em; }"
      , ".choice { padding-left: 1em; }"
      ]
  Lucid.body_ $ do
    Lucid.h1_ "2021 State of Haskell Survey Results"

    Lucid.ol_ . Monad.forM_ Survey.sections $ \ section -> Lucid.li_ $ do
      Lucid.a_ [Lucid.href_ $ "#" <> Section.anchor section]
        . Lucid.toHtml
        $ Section.title section
      Lucid.ol_ . Monad.forM_ (Section.questions section) $ \ question -> Lucid.li_
        . Lucid.a_ [Lucid.href_ $ "#" <> Section.anchor section <> Question.anchor question]
        . Lucid.toHtml
        $ Question.prompt question

    Monad.forM_ Survey.sections $ \ section -> do
      Lucid.h2_ [Lucid.id_ $ Section.anchor section]
        . Lucid.toHtml
        $ Section.title section
      Monad.forM_ (Section.questions section) $ \ question -> do
        Lucid.h3_ [Lucid.id_ $ Section.anchor section <> Question.anchor question]
          . Lucid.toHtml
          $ Question.prompt question
        let
          s = Section.index section
          q = Question.index question
        case Question.answer question of
          Answer.Single choices -> do
            Lucid.p_ "Optional. Single select."
            makeSingleChart (getSingle s q) choices responses
          Answer.Multi other choices -> do
            Lucid.p_ "Optional. Multi select."
            makeMultiChart other (getMulti s q) choices responses
          Answer.Extension extensions -> do
            Lucid.p_ "Optional. Multi select."
            makeExtensionChart (getExtension s q) extensions responses
          Answer.Free -> Lucid.p_ "Optional. Free response answers were collected but not analyzed."

makeSingleChart
  :: (Response.Response -> Maybe (Singleton.Singleton Text.Text))
  -> Vector.Vector Text.Text
  -> Vector.Vector Response.Response
  -> Lucid.Html ()
makeSingleChart f = makeChart Other.Forbid
  $ maybe Set.empty (Set.singleton . Singleton.unwrap)
  . f

getSingle
  :: Natural.Natural
  -> Natural.Natural
  -> Response.Response
  -> Maybe (Singleton.Singleton Text.Text)
getSingle s q = case (s, q) of
  (0, 1) -> Response.s0q1
  (0, 2) -> Response.s0q2
  (0, 4) -> Response.s0q4
  (0, 5) -> Response.s0q5
  (0, 6) -> Response.s0q6
  (0, 8) -> Response.s0q8
  (1, 0) -> Response.s1q0
  (1, 1) -> Response.s1q1
  (2, 2) -> Response.s2q2
  (2, 6) -> Response.s2q6
  (6, 0) -> Response.s6q0
  (6, 1) -> Response.s6q1
  (6, 2) -> Response.s6q2
  (6, 3) -> Response.s6q3
  (6, 4) -> Response.s6q4
  (6, 5) -> Response.s6q5
  (6, 6) -> Response.s6q6
  (6, 7) -> Response.s6q7
  (6, 8) -> Response.s6q8
  (6, 9) -> Response.s6q9
  (6, 10) -> Response.s6q10
  (6, 11) -> Response.s6q11
  (6, 12) -> Response.s6q12
  (6, 13) -> Response.s6q13
  (6, 14) -> Response.s6q14
  (6, 15) -> Response.s6q15
  (6, 16) -> Response.s6q16
  (6, 17) -> Response.s6q17
  (6, 18) -> Response.s6q18
  (6, 19) -> Response.s6q19
  (6, 20) -> Response.s6q20
  (6, 21) -> Response.s6q21
  (6, 22) -> Response.s6q22
  (6, 23) -> Response.s6q23
  (7, 0) -> Response.s7q0
  (7, 2) -> Response.s7q2
  (7, 3) -> Response.s7q3
  (7, 4) -> Response.s7q4
  (7, 5) -> Response.s7q5
  (7, 6) -> Response.s7q6
  (7, 7) -> Response.s7q7
  (7, 8) -> Response.s7q8
  (7, 9) -> Response.s7q9
  (7, 10) -> Response.s7q10
  (9, 0) -> Response.s9q0
  (9, 1) -> Response.s9q1
  (10, 0) -> Just . Singleton.Singleton . Text.pack . Time.formatTime Time.defaultTimeLocale "%Y-%m-%d" . Timestamp.unwrap . Singleton.unwrap . Response.finishedAt
  (10, 1) -> Just . Singleton.Singleton . Bool.bool "No" "Yes" . Choice.unwrap . Response.s0q0
  _ -> error $ "getSingle " <> show s <> " " <> show q

makeMultiChart
  :: Other.Other
  -> (Response.Response -> Bag.Bag Text.Text)
  -> Vector.Vector Text.Text
  -> Vector.Vector Response.Response
  -> Lucid.Html ()
makeMultiChart other f = makeChart other $ Bag.unwrap . f

getMulti
  :: Natural.Natural
  -> Natural.Natural
  -> Response.Response
  -> Bag.Bag Text.Text
getMulti s q = case (s, q) of
  (0, 3) -> Response.s0q3
  (0, 7) -> Response.s0q7
  (0, 9) -> Response.s0q9
  (0, 10) -> Response.s0q10
  (0, 11) -> Response.s0q11
  (0, 12) -> Response.s0q12
  (1, 2) -> Response.s1q2
  (1, 3) -> Response.s1q3
  (2, 0) -> Response.s2q0
  (2, 1) -> Response.s2q1
  (2, 3) -> Response.s2q3
  (2, 4) -> Response.s2q4
  (3, 0) -> Response.s3q0
  (3, 1) -> Response.s3q1
  (3, 2) -> Response.s3q2
  (3, 3) -> Response.s3q3
  (3, 4) -> Response.s3q4
  (3, 5) -> Response.s3q5
  (3, 6) -> Response.s3q6
  (4, 0) -> Response.s4q0
  (4, 1) -> Response.s4q1
  (5, 0) -> Response.s5q0
  (5, 1) -> Response.s5q1
  (7, 1) -> Response.s7q1
  (8, 0) -> Response.s8q0
  (8, 1) -> Response.s8q1
  _ -> error $ "getMulti " <> show s <> " " <> show q

makeExtensionChart
  :: (Int -> Response.Response -> Maybe (Singleton.Singleton Choice.Choice))
  -> Vector.Vector Text.Text
  -> Vector.Vector Response.Response
  -> Lucid.Html ()
makeExtensionChart f extensions responses = do
  let
    total = fromIntegral $ Vector.length responses :: Double
    xs = List.sortOn (Ord.Down . fst . snd)
      . Map.toList
      . fmap ((\ m -> (Map.findWithDefault 0 True m, Map.findWithDefault 0 False m)) . frequencies)
      . Map.unionsWith (<>)
      . fmap (\ response -> Map.fromList
        . fmap (\ (index, extension) ->
          ( extension
          , maybe [] (pure . Choice.unwrap . Singleton.unwrap) $ f index response
          ))
        . Vector.toList
        $ Vector.indexed extensions)
      $ Vector.toList responses
  Lucid.div_ [Lucid.class_ "answer"]
    . Monad.forM_ xs
    $ \ (extension, (pro, con)) -> Lucid.div_ [Lucid.class_ "row"] $ do
      let
        proPct = 100 * fromIntegral pro / total
        conPct = 100 * fromIntegral con / total
      Lucid.div_ [Lucid.class_ "bar blue", Lucid.style_ . Text.pack $ Printf.printf "width: %.2f%%;" proPct] mempty
      Lucid.div_ [Lucid.class_ "bar red", Lucid.style_ . Text.pack $ Printf.printf "left: auto; right: 0; width: %.2f%%;" conPct] mempty
      Lucid.div_ [Lucid.class_ "percent"] . Lucid.toHtml $ "+" <> show (round proPct :: Int) <> "%"
      Lucid.div_ [Lucid.class_ "percent"] . Lucid.toHtml $ "-" <> show (round conPct :: Int) <> "%"
      Lucid.div_ [Lucid.class_ "count"] . Lucid.toHtml $ "+" <> show pro
      Lucid.div_ [Lucid.class_ "count"] . Lucid.toHtml $ "-" <> show con
      Lucid.div_ [Lucid.class_ "choice"] $ Lucid.toHtml extension

getExtension
  :: Natural.Natural
  -> Natural.Natural
  -> Int
  -> Response.Response
  -> Maybe (Singleton.Singleton Choice.Choice)
getExtension s q = case (s, q) of
  (2, 5) -> \ c -> case c of
    0 -> Response.s2q5c0
    1 -> Response.s2q5c1
    2 -> Response.s2q5c2
    3 -> Response.s2q5c3
    4 -> Response.s2q5c4
    5 -> Response.s2q5c5
    6 -> Response.s2q5c6
    7 -> Response.s2q5c7
    8 -> Response.s2q5c8
    9 -> Response.s2q5c9
    10 -> Response.s2q5c10
    11 -> Response.s2q5c11
    12 -> Response.s2q5c12
    13 -> Response.s2q5c13
    14 -> Response.s2q5c14
    15 -> Response.s2q5c15
    16 -> Response.s2q5c16
    17 -> Response.s2q5c17
    18 -> Response.s2q5c18
    19 -> Response.s2q5c19
    20 -> Response.s2q5c20
    21 -> Response.s2q5c21
    22 -> Response.s2q5c22
    23 -> Response.s2q5c23
    24 -> Response.s2q5c24
    25 -> Response.s2q5c25
    26 -> Response.s2q5c26
    27 -> Response.s2q5c27
    28 -> Response.s2q5c28
    29 -> Response.s2q5c29
    30 -> Response.s2q5c30
    31 -> Response.s2q5c31
    32 -> Response.s2q5c32
    33 -> Response.s2q5c33
    34 -> Response.s2q5c34
    35 -> Response.s2q5c35
    36 -> Response.s2q5c36
    37 -> Response.s2q5c37
    38 -> Response.s2q5c38
    39 -> Response.s2q5c39
    40 -> Response.s2q5c40
    41 -> Response.s2q5c41
    42 -> Response.s2q5c42
    43 -> Response.s2q5c43
    44 -> Response.s2q5c44
    45 -> Response.s2q5c45
    46 -> Response.s2q5c46
    47 -> Response.s2q5c47
    48 -> Response.s2q5c48
    49 -> Response.s2q5c49
    50 -> Response.s2q5c50
    51 -> Response.s2q5c51
    52 -> Response.s2q5c52
    53 -> Response.s2q5c53
    54 -> Response.s2q5c54
    55 -> Response.s2q5c55
    56 -> Response.s2q5c56
    57 -> Response.s2q5c57
    58 -> Response.s2q5c58
    59 -> Response.s2q5c59
    60 -> Response.s2q5c60
    61 -> Response.s2q5c61
    62 -> Response.s2q5c62
    63 -> Response.s2q5c63
    64 -> Response.s2q5c64
    65 -> Response.s2q5c65
    66 -> Response.s2q5c66
    67 -> Response.s2q5c67
    68 -> Response.s2q5c68
    69 -> Response.s2q5c69
    70 -> Response.s2q5c70
    71 -> Response.s2q5c71
    72 -> Response.s2q5c72
    73 -> Response.s2q5c73
    74 -> Response.s2q5c74
    75 -> Response.s2q5c75
    76 -> Response.s2q5c76
    77 -> Response.s2q5c77
    78 -> Response.s2q5c78
    79 -> Response.s2q5c79
    80 -> Response.s2q5c80
    81 -> Response.s2q5c81
    82 -> Response.s2q5c82
    83 -> Response.s2q5c83
    84 -> Response.s2q5c84
    85 -> Response.s2q5c85
    86 -> Response.s2q5c86
    87 -> Response.s2q5c87
    88 -> Response.s2q5c88
    89 -> Response.s2q5c89
    90 -> Response.s2q5c90
    91 -> Response.s2q5c91
    92 -> Response.s2q5c92
    93 -> Response.s2q5c93
    94 -> Response.s2q5c94
    95 -> Response.s2q5c95
    96 -> Response.s2q5c96
    97 -> Response.s2q5c97
    98 -> Response.s2q5c98
    99 -> Response.s2q5c99
    100 -> Response.s2q5c100
    101 -> Response.s2q5c101
    102 -> Response.s2q5c102
    103 -> Response.s2q5c103
    104 -> Response.s2q5c104
    105 -> Response.s2q5c105
    106 -> Response.s2q5c106
    107 -> Response.s2q5c107
    108 -> Response.s2q5c108
    109 -> Response.s2q5c109
    110 -> Response.s2q5c110
    111 -> Response.s2q5c111
    112 -> Response.s2q5c112
    _ -> error $ "getExtension " <> show s <> " " <> show q <> " " <> show c
  _ -> error $ "getExtension " <> show s <> " " <> show q

makeChart
  :: Other.Other
  -> (Response.Response -> Set.Set Text.Text)
  -> Vector.Vector Text.Text
  -> Vector.Vector Response.Response
  -> Lucid.Html ()
makeChart other f choices responses = do
  let
    total = Vector.length responses
    xs = frequencies . concatMap (Set.toList . f) $ Vector.toList responses
    choiceList = Vector.toList choices
    leftovers = Map.withoutKeys xs . Set.fromList $ ("n/a" :) choiceList
    counts = fmap (\ c -> (c, Map.findWithDefault 0 c xs)) choiceList
      <> case other of
        Other.Allow -> [("Other", sum $ Map.elems leftovers)]
        Other.Forbid -> if Map.null leftovers then [] else error $ show leftovers
  Lucid.div_ [Lucid.class_ "answer"]
    . Monad.forM_ counts
    $ \ (choice, count) -> Lucid.div_ [Lucid.class_ "row"] $ do
      let percent = 100 * fromIntegral count / fromIntegral total :: Double
      Lucid.div_ [Lucid.class_ "bar purple", Lucid.style_ . Text.pack $ Printf.printf "width: %.2f%%;" percent] mempty
      Lucid.div_ [Lucid.class_ "percent"] . Lucid.toHtml $ show (round percent :: Int) <> "%"
      Lucid.div_ [Lucid.class_ "count"] . Lucid.toHtml $ show count
      Lucid.div_ [Lucid.class_ "choice"] $ Lucid.toHtml choice

frequencies :: Ord a => [a] -> Map.Map a Int
frequencies = Map.fromListWith (+) . fmap (flip (,) 1)
