{-# LANGUAGE NamedFieldPuns #-}

module HW_Response where

import qualified Data.Aeson as Aeson
import qualified Data.Aeson.Types as Aeson
import qualified Data.Char as Char
import qualified Data.Csv as Csv
import qualified Data.String as String
import qualified Data.Text as Text
import qualified Data.Text.Encoding as Text
import qualified Data.Vector as Vector
import qualified HW_Bag as Bag
import qualified HW_Choice as Choice
import qualified HW_Singleton as Singleton
import qualified HW_Timestamp as Timestamp

data Response = Response
  { startedAt :: Singleton.Singleton Timestamp.Timestamp
  , finishedAt :: Singleton.Singleton Timestamp.Timestamp
  , s0q0 :: Choice.Choice -- ^ What is your email address?

  , s0q1 :: Maybe (Singleton.Singleton Text.Text) -- ^ Do you use Haskell?
  , s0q2 :: Maybe (Singleton.Singleton Text.Text) -- ^ If you stopped using Haskell, how long did you use it before you stopped?
  , s0q3 :: Bag.Bag Text.Text -- ^ If you do not use Haskell, why not?
  , s0q4 :: Maybe (Singleton.Singleton Text.Text) -- ^ How many years have you been using Haskell?
  , s0q5 :: Maybe (Singleton.Singleton Text.Text) -- ^ How frequently do you use Haskell?
  , s0q6 :: Maybe (Singleton.Singleton Text.Text) -- ^ How would you rate your proficiency in Haskell?
  , s0q7 :: Bag.Bag Text.Text -- ^ Where do you use Haskell?
  , s0q8 :: Maybe (Singleton.Singleton Text.Text) -- ^ Do you use Haskell at work?
  , s0q9 :: Bag.Bag Text.Text -- ^ If you do not use Haskell at work, why not?
  , s0q10 :: Bag.Bag Text.Text -- ^ Which programming languages other than Haskell are you fluent in?
  , s0q11 :: Bag.Bag Text.Text -- ^ Which types of software do you develop with Haskell?
  , s0q12 :: Bag.Bag Text.Text -- ^ Which industries do you use Haskell in?

  , s1q0 :: Maybe (Singleton.Singleton Text.Text) -- ^ How many Haskell projects do you contribute to?
  , s1q1 :: Maybe (Singleton.Singleton Text.Text) -- ^ What is the total size of all the Haskell projects you contribute to?
  , s1q2 :: Bag.Bag Text.Text -- ^ Which platforms do you develop Haskell on?
  , s1q3 :: Bag.Bag Text.Text -- ^ Which platforms do you target?

  , s2q0 :: Bag.Bag Text.Text -- ^ Which Haskell compilers do you use?
  , s2q1 :: Bag.Bag Text.Text -- ^ Which installation methods do you use for your Haskell compiler?
  , s2q2 :: Maybe (Singleton.Singleton Text.Text) -- ^ Has upgrading your Haskell compiler broken your code in the last year?
  , s2q3 :: Bag.Bag Text.Text -- ^ How has upgrading your Haskell compiler broken your code in the last year?
  , s2q4 :: Bag.Bag Text.Text -- ^ Which versions of GHC do you use?
  , s2q5c0 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ AllowAmbiguousTypes
  , s2q5c1 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ApplicativeDo
  , s2q5c2 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Arrows
  , s2q5c3 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ BangPatterns
  , s2q5c4 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ BinaryLiterals
  , s2q5c5 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ BlockArguments
  , s2q5c6 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ CApiFFI
  , s2q5c7 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ConstrainedClassMethods
  , s2q5c8 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ConstraintKinds
  , s2q5c9 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Cpp
  , s2q5c10 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DataKinds
  , s2q5c11 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DatatypeContexts
  , s2q5c12 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DefaultSignatures
  , s2q5c13 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveAnyClass
  , s2q5c14 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveDataTypeable
  , s2q5c15 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveFoldable
  , s2q5c16 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveFunctor
  , s2q5c17 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveGeneric
  , s2q5c18 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveLift
  , s2q5c19 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DeriveTraversable
  , s2q5c20 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DerivingStrategies
  , s2q5c21 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DerivingVia
  , s2q5c22 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DisambiguateRecordFields
  , s2q5c23 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ DuplicateRecordFields
  , s2q5c24 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ EmptyCase
  , s2q5c25 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ExistentialQuantification
  , s2q5c26 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ExplicitForAll
  , s2q5c27 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ExplicitNamespaces
  , s2q5c28 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ExtendedDefaultRules
  , s2q5c29 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ FlexibleContexts
  , s2q5c30 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ FlexibleInstances
  , s2q5c31 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ForeignFunctionInterface
  , s2q5c32 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ FunctionalDependencies
  , s2q5c33 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ GADTs
  , s2q5c34 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ GADTSyntax
  , s2q5c35 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ GeneralizedNewtypeDeriving
  , s2q5c36 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ HexFloatLiterals
  , s2q5c37 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ImplicitParams
  , s2q5c38 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ImportQualifiedPost
  , s2q5c39 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ImpredicativeTypes
  , s2q5c40 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ IncoherentInstances
  , s2q5c41 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ InstanceSigs
  , s2q5c42 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ InterruptibleFFI
  , s2q5c43 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ KindSignatures
  , s2q5c44 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ LambdaCase
  , s2q5c45 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ LiberalTypeSynonyms
  , s2q5c46 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ LinearTypes
  , s2q5c47 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ MagicHash
  , s2q5c48 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ MonadComprehensions
  , s2q5c49 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ MonoLocalBinds
  , s2q5c50 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ MultiParamTypeClasses
  , s2q5c51 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ MultiWayIf
  , s2q5c52 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NamedFieldPuns
  , s2q5c53 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NamedWildCards
  , s2q5c54 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NegativeLiterals
  , s2q5c55 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoEmptyDataDecls
  , s2q5c56 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoFieldSelectors
  , s2q5c57 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoImplicitPrelude
  , s2q5c58 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoMonadFailDesugaring
  , s2q5c59 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoMonomorphismRestriction
  , s2q5c60 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoPatternGuards
  , s2q5c61 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoStarIsType
  , s2q5c62 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NoTraditionalRecordSyntax
  , s2q5c63 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NPlusKPatterns
  , s2q5c64 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NullaryTypeClasses
  , s2q5c65 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NumDecimals
  , s2q5c66 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ NumericUnderscores
  , s2q5c67 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverlappingInstances
  , s2q5c68 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverloadedLabels
  , s2q5c69 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverloadedLists
  , s2q5c70 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverloadedRecordDot
  , s2q5c71 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverloadedRecordUpdate
  , s2q5c72 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ OverloadedStrings
  , s2q5c73 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ PackageImports
  , s2q5c74 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ParallelListComp
  , s2q5c75 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ PartialTypeSignatures
  , s2q5c76 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ PatternSynonyms
  , s2q5c77 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ PolyKinds
  , s2q5c78 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ PostfixOperators
  , s2q5c79 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ QuantifiedConstraints
  , s2q5c80 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ QuasiQuotes
  , s2q5c81 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Rank2Types
  , s2q5c82 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ RankNTypes
  , s2q5c83 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ RebindableSyntax
  , s2q5c84 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ RecordWildCards
  , s2q5c85 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ RecursiveDo
  , s2q5c86 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ RoleAnnotations
  , s2q5c87 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ScopedTypeVariables
  , s2q5c88 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ StandaloneDeriving
  , s2q5c89 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ StandaloneKindSignatures
  , s2q5c90 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ StaticPointers
  , s2q5c91 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Strict
  , s2q5c92 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ StrictData
  , s2q5c93 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TemplateHaskell
  , s2q5c94 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TemplateHaskellQuotes
  , s2q5c95 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TransformListComp
  , s2q5c96 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Trustworthy
  , s2q5c97 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TupleSections
  , s2q5c98 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeApplications
  , s2q5c99 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeFamilies
  , s2q5c100 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeFamilyDependencies
  , s2q5c101 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeInType
  , s2q5c102 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeOperators
  , s2q5c103 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ TypeSynonymInstances
  , s2q5c104 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UnboxedSums
  , s2q5c105 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UnboxedTuples
  , s2q5c106 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UndecidableInstances
  , s2q5c107 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UndecidableSuperClasses
  , s2q5c108 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UnicodeSyntax
  , s2q5c109 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UnliftedDatatypes
  , s2q5c110 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ UnliftedNewtypes
  , s2q5c111 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ Unsafe
  , s2q5c112 :: Maybe (Singleton.Singleton Choice.Choice) -- ^ ViewPatterns
  , s2q6 :: Maybe (Singleton.Singleton Text.Text) -- ^ How important do you feel it would be to have a new version of the Haskell language standard?

  , s3q0 :: Bag.Bag Text.Text -- ^ Which build tools do you use for Haskell?
  , s3q1 :: Bag.Bag Text.Text -- ^ Which editors do you use for Haskell?
  , s3q2 :: Bag.Bag Text.Text -- ^ Which IDEs do you use for Haskell?
  , s3q3 :: Bag.Bag Text.Text -- ^ Which version control systems do you use for Haskell?
  , s3q4 :: Bag.Bag Text.Text -- ^ Where do you get Haskell packages from?
  , s3q5 :: Bag.Bag Text.Text -- ^ Which tools do you use to test Haskell code?
  , s3q6 :: Bag.Bag Text.Text -- ^ Which tools do you use to benchmark Haskell code?

  , s4q0 :: Bag.Bag Text.Text -- ^ Which tools do you use to deploy Haskell applications?
  , s4q1 :: Bag.Bag Text.Text -- ^ Where do you deploy Haskell applications?

  , s5q0 :: Bag.Bag Text.Text -- ^ Where do you interact with the Haskell community?
  , s5q1 :: Bag.Bag Text.Text -- ^ Which of the following Haskell topics would you like to see more written about?

  , s6q0 :: Maybe (Singleton.Singleton Text.Text) -- ^ I feel welcome in the Haskell community.
  , s6q1 :: Maybe (Singleton.Singleton Text.Text) -- ^ I am satisfied with Haskell as a language.
  , s6q2 :: Maybe (Singleton.Singleton Text.Text) -- ^ I am satisfied with Haskell's compilers, such as GHC.
  , s6q3 :: Maybe (Singleton.Singleton Text.Text) -- ^ I am satisfied with Haskell's build tools, such as Cabal.
  , s6q4 :: Maybe (Singleton.Singleton Text.Text) -- ^ I am satisfied with Haskell's package repositories, such as Hackage.
  , s6q5 :: Maybe (Singleton.Singleton Text.Text) -- ^ I can find Haskell libraries for the things that I need.
  , s6q6 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think Haskell libraries are high quality.
  , s6q7 :: Maybe (Singleton.Singleton Text.Text) -- ^ I have a good understanding of Haskell best practices.
  , s6q8 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think Haskell libraries are well documented.
  , s6q9 :: Maybe (Singleton.Singleton Text.Text) -- ^ I can easily compare competing Haskell libraries to select the best one.
  , s6q10 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think that Haskell libraries are easy to use.
  , s6q11 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think that Haskell libraries provide a stable API.
  , s6q12 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think that Haskell libraries work well together.
  , s6q13 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think that software written in Haskell is easy to maintain.
  , s6q14 :: Maybe (Singleton.Singleton Text.Text) -- ^ Once my Haskell program compiles, it generally does what I intended.
  , s6q15 :: Maybe (Singleton.Singleton Text.Text) -- ^ I think that Haskell libraries perform well.
  , s6q16 :: Maybe (Singleton.Singleton Text.Text) -- ^ Haskell's performance meets my needs.
  , s6q17 :: Maybe (Singleton.Singleton Text.Text) -- ^ I can easily reason about the performance of my Haskell code.
  , s6q18 :: Maybe (Singleton.Singleton Text.Text) -- ^ I would recommend using Haskell to others.
  , s6q19 :: Maybe (Singleton.Singleton Text.Text) -- ^ I would prefer to use Haskell for my next new project.
  , s6q20 :: Maybe (Singleton.Singleton Text.Text) -- ^ Haskell is working well for my team.
  , s6q21 :: Maybe (Singleton.Singleton Text.Text) -- ^ Haskell is critical to my company's success.
  , s6q22 :: Maybe (Singleton.Singleton Text.Text) -- ^ As a candidate, I can easily find Haskell jobs.
  , s6q23 :: Maybe (Singleton.Singleton Text.Text) -- ^ As a hiring manager, I can easily find qualified Haskell candidates.

  , s7q0 :: Maybe (Singleton.Singleton Text.Text) -- ^ Which country do you live in?
  , s7q1 :: Bag.Bag Text.Text -- ^ Do you consider yourself a member of an underrepresented or marginalized group in technology?
  , s7q2 :: Maybe (Singleton.Singleton Text.Text) -- ^ Do you feel your belonging to an underrepresented or marginalized group in technology makes it difficult for you to participate in the Haskell community?
  , s7q3 :: Maybe (Singleton.Singleton Text.Text) -- ^ Are you a student?
  , s7q4 :: Maybe (Singleton.Singleton Text.Text) -- ^ What is the highest level of education you have completed?
  , s7q5 :: Maybe (Singleton.Singleton Text.Text) -- ^ What is your employment status?
  , s7q6 :: Maybe (Singleton.Singleton Text.Text) -- ^ How large is the company you work for?
  , s7q7 :: Maybe (Singleton.Singleton Text.Text) -- ^ How many years have you been coding?
  , s7q8 :: Maybe (Singleton.Singleton Text.Text) -- ^ How many years have you been coding professionally?
  , s7q9 :: Maybe (Singleton.Singleton Text.Text) -- ^ Do you code as a hobby?
  , s7q10 :: Maybe (Singleton.Singleton Text.Text) -- ^ Have you contributed to any open source projects?

  , s8q0 :: Bag.Bag Text.Text -- ^ Did you take any previous surveys?
  , s8q1 :: Bag.Bag Text.Text -- ^ How did you hear about this survey?

  , s9q0 :: Maybe (Singleton.Singleton Text.Text) -- ^ If you wanted to convince someone to use Haskell, what would you say?
  , s9q1 :: Maybe (Singleton.Singleton Text.Text) -- ^ If you could change one thing about Haskell, what would it be?
  } deriving (Eq, Show)

instance Aeson.FromJSON Response where
  parseJSON = Aeson.withObject "Response" $ \ object -> do
    startedAt <- required object "started-at"
    finishedAt <- required object "finished-at"
    s0q0 <- Choice.Choice
      . not
      . Text.all Char.isSpace
      . maybe Text.empty Singleton.unwrap
      <$> optional object "section-0-question-0"

    s0q1 <- optional object "section-0-question-1"
    s0q2 <- optional object "section-0-question-2"
    s0q3 <- withDefault Bag.empty $ optional object "section-0-question-3"
    s0q4 <- optional object "section-0-question-4"
    s0q5 <- optional object "section-0-question-5"
    s0q6 <- optional object "section-0-question-6"
    s0q7 <- withDefault Bag.empty $ optional object "section-0-question-7"
    s0q8 <- optional object "section-0-question-8"
    s0q9 <- withDefault Bag.empty $ optional object "section-0-question-9"
    s0q10 <- withDefault Bag.empty $ optional object "section-0-question-10"
    s0q11 <- withDefault Bag.empty $ optional object "section-0-question-11"
    s0q12 <- withDefault Bag.empty $ optional object "section-0-question-12"

    s1q0 <- optional object "section-1-question-0"
    s1q1 <- optional object "section-1-question-1"
    s1q2 <- withDefault Bag.empty $ optional object "section-1-question-2"
    s1q3 <- withDefault Bag.empty $ optional object "section-1-question-3"

    s2q0 <- withDefault Bag.empty $ optional object "section-2-question-0"
    s2q1 <- withDefault Bag.empty $ optional object "section-2-question-1"
    s2q2 <- optional object "section-2-question-2"
    s2q3 <- withDefault Bag.empty $ optional object "section-2-question-3"
    s2q4 <- withDefault Bag.empty $ optional object "section-2-question-4"
    s2q5c0 <- optional object "section-2-question-5-choice-0"
    s2q5c1 <- optional object "section-2-question-5-choice-1"
    s2q5c2 <- optional object "section-2-question-5-choice-2"
    s2q5c3 <- optional object "section-2-question-5-choice-3"
    s2q5c4 <- optional object "section-2-question-5-choice-4"
    s2q5c5 <- optional object "section-2-question-5-choice-5"
    s2q5c6 <- optional object "section-2-question-5-choice-6"
    s2q5c7 <- optional object "section-2-question-5-choice-7"
    s2q5c8 <- optional object "section-2-question-5-choice-8"
    s2q5c9 <- optional object "section-2-question-5-choice-9"
    s2q5c10 <- optional object "section-2-question-5-choice-10"
    s2q5c11 <- optional object "section-2-question-5-choice-11"
    s2q5c12 <- optional object "section-2-question-5-choice-12"
    s2q5c13 <- optional object "section-2-question-5-choice-13"
    s2q5c14 <- optional object "section-2-question-5-choice-14"
    s2q5c15 <- optional object "section-2-question-5-choice-15"
    s2q5c16 <- optional object "section-2-question-5-choice-16"
    s2q5c17 <- optional object "section-2-question-5-choice-17"
    s2q5c18 <- optional object "section-2-question-5-choice-18"
    s2q5c19 <- optional object "section-2-question-5-choice-19"
    s2q5c20 <- optional object "section-2-question-5-choice-20"
    s2q5c21 <- optional object "section-2-question-5-choice-21"
    s2q5c22 <- optional object "section-2-question-5-choice-22"
    s2q5c23 <- optional object "section-2-question-5-choice-23"
    s2q5c24 <- optional object "section-2-question-5-choice-24"
    s2q5c25 <- optional object "section-2-question-5-choice-25"
    s2q5c26 <- optional object "section-2-question-5-choice-26"
    s2q5c27 <- optional object "section-2-question-5-choice-27"
    s2q5c28 <- optional object "section-2-question-5-choice-28"
    s2q5c29 <- optional object "section-2-question-5-choice-29"
    s2q5c30 <- optional object "section-2-question-5-choice-30"
    s2q5c31 <- optional object "section-2-question-5-choice-31"
    s2q5c32 <- optional object "section-2-question-5-choice-32"
    s2q5c33 <- optional object "section-2-question-5-choice-33"
    s2q5c34 <- optional object "section-2-question-5-choice-34"
    s2q5c35 <- optional object "section-2-question-5-choice-35"
    s2q5c36 <- optional object "section-2-question-5-choice-36"
    s2q5c37 <- optional object "section-2-question-5-choice-37"
    s2q5c38 <- optional object "section-2-question-5-choice-38"
    s2q5c39 <- optional object "section-2-question-5-choice-39"
    s2q5c40 <- optional object "section-2-question-5-choice-40"
    s2q5c41 <- optional object "section-2-question-5-choice-41"
    s2q5c42 <- optional object "section-2-question-5-choice-42"
    s2q5c43 <- optional object "section-2-question-5-choice-43"
    s2q5c44 <- optional object "section-2-question-5-choice-44"
    s2q5c45 <- optional object "section-2-question-5-choice-45"
    s2q5c46 <- optional object "section-2-question-5-choice-46"
    s2q5c47 <- optional object "section-2-question-5-choice-47"
    s2q5c48 <- optional object "section-2-question-5-choice-48"
    s2q5c49 <- optional object "section-2-question-5-choice-49"
    s2q5c50 <- optional object "section-2-question-5-choice-50"
    s2q5c51 <- optional object "section-2-question-5-choice-51"
    s2q5c52 <- optional object "section-2-question-5-choice-52"
    s2q5c53 <- optional object "section-2-question-5-choice-53"
    s2q5c54 <- optional object "section-2-question-5-choice-54"
    s2q5c55 <- optional object "section-2-question-5-choice-55"
    s2q5c56 <- optional object "section-2-question-5-choice-56"
    s2q5c57 <- optional object "section-2-question-5-choice-57"
    s2q5c58 <- optional object "section-2-question-5-choice-58"
    s2q5c59 <- optional object "section-2-question-5-choice-59"
    s2q5c60 <- optional object "section-2-question-5-choice-60"
    s2q5c61 <- optional object "section-2-question-5-choice-61"
    s2q5c62 <- optional object "section-2-question-5-choice-62"
    s2q5c63 <- optional object "section-2-question-5-choice-63"
    s2q5c64 <- optional object "section-2-question-5-choice-64"
    s2q5c65 <- optional object "section-2-question-5-choice-65"
    s2q5c66 <- optional object "section-2-question-5-choice-66"
    s2q5c67 <- optional object "section-2-question-5-choice-67"
    s2q5c68 <- optional object "section-2-question-5-choice-68"
    s2q5c69 <- optional object "section-2-question-5-choice-69"
    s2q5c70 <- optional object "section-2-question-5-choice-70"
    s2q5c71 <- optional object "section-2-question-5-choice-71"
    s2q5c72 <- optional object "section-2-question-5-choice-72"
    s2q5c73 <- optional object "section-2-question-5-choice-73"
    s2q5c74 <- optional object "section-2-question-5-choice-74"
    s2q5c75 <- optional object "section-2-question-5-choice-75"
    s2q5c76 <- optional object "section-2-question-5-choice-76"
    s2q5c77 <- optional object "section-2-question-5-choice-77"
    s2q5c78 <- optional object "section-2-question-5-choice-78"
    s2q5c79 <- optional object "section-2-question-5-choice-79"
    s2q5c80 <- optional object "section-2-question-5-choice-80"
    s2q5c81 <- optional object "section-2-question-5-choice-81"
    s2q5c82 <- optional object "section-2-question-5-choice-82"
    s2q5c83 <- optional object "section-2-question-5-choice-83"
    s2q5c84 <- optional object "section-2-question-5-choice-84"
    s2q5c85 <- optional object "section-2-question-5-choice-85"
    s2q5c86 <- optional object "section-2-question-5-choice-86"
    s2q5c87 <- optional object "section-2-question-5-choice-87"
    s2q5c88 <- optional object "section-2-question-5-choice-88"
    s2q5c89 <- optional object "section-2-question-5-choice-89"
    s2q5c90 <- optional object "section-2-question-5-choice-90"
    s2q5c91 <- optional object "section-2-question-5-choice-91"
    s2q5c92 <- optional object "section-2-question-5-choice-92"
    s2q5c93 <- optional object "section-2-question-5-choice-93"
    s2q5c94 <- optional object "section-2-question-5-choice-94"
    s2q5c95 <- optional object "section-2-question-5-choice-95"
    s2q5c96 <- optional object "section-2-question-5-choice-96"
    s2q5c97 <- optional object "section-2-question-5-choice-97"
    s2q5c98 <- optional object "section-2-question-5-choice-98"
    s2q5c99 <- optional object "section-2-question-5-choice-99"
    s2q5c100 <- optional object "section-2-question-5-choice-100"
    s2q5c101 <- optional object "section-2-question-5-choice-101"
    s2q5c102 <- optional object "section-2-question-5-choice-102"
    s2q5c103 <- optional object "section-2-question-5-choice-103"
    s2q5c104 <- optional object "section-2-question-5-choice-104"
    s2q5c105 <- optional object "section-2-question-5-choice-105"
    s2q5c106 <- optional object "section-2-question-5-choice-106"
    s2q5c107 <- optional object "section-2-question-5-choice-107"
    s2q5c108 <- optional object "section-2-question-5-choice-108"
    s2q5c109 <- optional object "section-2-question-5-choice-109"
    s2q5c110 <- optional object "section-2-question-5-choice-110"
    s2q5c111 <- optional object "section-2-question-5-choice-111"
    s2q5c112 <- optional object "section-2-question-5-choice-112"
    s2q6 <- optional object "section-2-question-6"

    s3q0 <- withDefault Bag.empty $ optional object "section-3-question-0"
    s3q1 <- withDefault Bag.empty $ optional object "section-3-question-1"
    s3q2 <- withDefault Bag.empty $ optional object "section-3-question-2"
    s3q3 <- withDefault Bag.empty $ optional object "section-3-question-3"
    s3q4 <- withDefault Bag.empty $ optional object "section-3-question-4"
    s3q5 <- withDefault Bag.empty $ optional object "section-3-question-5"
    s3q6 <- withDefault Bag.empty $ optional object "section-3-question-6"

    s4q0 <- withDefault Bag.empty $ optional object "section-4-question-0"
    s4q1 <- withDefault Bag.empty $ optional object "section-4-question-1"

    s5q0 <- withDefault Bag.empty $ optional object "section-5-question-0"
    s5q1 <- withDefault Bag.empty $ optional object "section-5-question-1"

    s6q0 <- optional object "section-6-question-0"
    s6q1 <- optional object "section-6-question-1"
    s6q2 <- optional object "section-6-question-2"
    s6q3 <- optional object "section-6-question-3"
    s6q4 <- optional object "section-6-question-4"
    s6q5 <- optional object "section-6-question-5"
    s6q6 <- optional object "section-6-question-6"
    s6q7 <- optional object "section-6-question-7"
    s6q8 <- optional object "section-6-question-8"
    s6q9 <- optional object "section-6-question-9"
    s6q10 <- optional object "section-6-question-10"
    s6q11 <- optional object "section-6-question-11"
    s6q12 <- optional object "section-6-question-12"
    s6q13 <- optional object "section-6-question-13"
    s6q14 <- optional object "section-6-question-14"
    s6q15 <- optional object "section-6-question-15"
    s6q16 <- optional object "section-6-question-16"
    s6q17 <- optional object "section-6-question-17"
    s6q18 <- optional object "section-6-question-18"
    s6q19 <- optional object "section-6-question-19"
    s6q20 <- optional object "section-6-question-20"
    s6q21 <- optional object "section-6-question-21"
    s6q22 <- optional object "section-6-question-22"
    s6q23 <- optional object "section-6-question-23"

    s7q0 <- optional object "section-7-question-0"
    s7q1 <- withDefault Bag.empty $ optional object "section-7-question-1"
    s7q2 <- optional object "section-7-question-2"
    s7q3 <- optional object "section-7-question-3"
    s7q4 <- optional object "section-7-question-4"
    s7q5 <- optional object "section-7-question-5"
    s7q6 <- optional object "section-7-question-6"
    s7q7 <- optional object "section-7-question-7"
    s7q8 <- optional object "section-7-question-8"
    s7q9 <- optional object "section-7-question-9"
    s7q10 <- optional object "section-7-question-10"

    s8q0 <- withDefault Bag.empty $ optional object "section-8-question-0"
    s8q1 <- withDefault Bag.empty $ optional object "section-8-question-1"

    s9q0 <- optional object "section-9-question-0"
    s9q1 <- optional object "section-9-question-1"

    pure Response
      { startedAt, finishedAt, s0q0
      , s0q1, s0q2, s0q3, s0q4, s0q5, s0q6, s0q7, s0q8, s0q9, s0q10, s0q11, s0q12
      , s1q0, s1q1, s1q2, s1q3
      , s2q0, s2q1, s2q2, s2q3, s2q4, s2q5c0, s2q5c1, s2q5c2, s2q5c3, s2q5c4, s2q5c5, s2q5c6, s2q5c7, s2q5c8, s2q5c9, s2q5c10, s2q5c11, s2q5c12, s2q5c13, s2q5c14, s2q5c15, s2q5c16, s2q5c17, s2q5c18, s2q5c19, s2q5c20, s2q5c21, s2q5c22, s2q5c23, s2q5c24, s2q5c25, s2q5c26, s2q5c27, s2q5c28, s2q5c29, s2q5c30, s2q5c31, s2q5c32, s2q5c33, s2q5c34, s2q5c35, s2q5c36, s2q5c37, s2q5c38, s2q5c39, s2q5c40, s2q5c41, s2q5c42, s2q5c43, s2q5c44, s2q5c45, s2q5c46, s2q5c47, s2q5c48, s2q5c49, s2q5c50, s2q5c51, s2q5c52, s2q5c53, s2q5c54, s2q5c55, s2q5c56, s2q5c57, s2q5c58, s2q5c59, s2q5c60, s2q5c61, s2q5c62, s2q5c63, s2q5c64, s2q5c65, s2q5c66, s2q5c67, s2q5c68, s2q5c69, s2q5c70, s2q5c71, s2q5c72, s2q5c73, s2q5c74, s2q5c75, s2q5c76, s2q5c77, s2q5c78, s2q5c79, s2q5c80, s2q5c81, s2q5c82, s2q5c83, s2q5c84, s2q5c85, s2q5c86, s2q5c87, s2q5c88, s2q5c89, s2q5c90, s2q5c91, s2q5c92, s2q5c93, s2q5c94, s2q5c95, s2q5c96, s2q5c97, s2q5c98, s2q5c99, s2q5c100, s2q5c101, s2q5c102, s2q5c103, s2q5c104, s2q5c105, s2q5c106, s2q5c107, s2q5c108, s2q5c109, s2q5c110, s2q5c111, s2q5c112, s2q6
      , s3q0, s3q1, s3q2, s3q3, s3q4, s3q5, s3q6
      , s4q0, s4q1
      , s5q0, s5q1
      , s6q0, s6q1, s6q2, s6q3, s6q4, s6q5, s6q6, s6q7, s6q8, s6q9, s6q10, s6q11, s6q12, s6q13, s6q14, s6q15, s6q16, s6q17, s6q18, s6q19, s6q20, s6q21, s6q22, s6q23
      , s7q0, s7q1, s7q2, s7q3, s7q4, s7q5, s7q6, s7q7, s7q8, s7q9, s7q10
      , s8q0, s8q1
      , s9q0, s9q1
      }

instance Aeson.ToJSON Response where
  toJSON x = Aeson.object
    [ pair "startedAt" $ startedAt x
    , pair "finishedAt" $ finishedAt x
    , pair "s0q0" $ s0q0 x
    , pair "s0q1" $ s0q1 x
    , pair "s0q2" $ s0q2 x
    , pair "s0q3" $ s0q3 x
    , pair "s0q4" $ s0q4 x
    , pair "s0q5" $ s0q5 x
    , pair "s0q6" $ s0q6 x
    , pair "s0q7" $ s0q7 x
    , pair "s0q8" $ s0q8 x
    , pair "s0q9" $ s0q9 x
    , pair "s0q10" $ s0q10 x
    , pair "s0q11" $ s0q11 x
    , pair "s0q12" $ s0q12 x
    , pair "s1q0" $ s1q0 x
    , pair "s1q1" $ s1q1 x
    , pair "s1q2" $ s1q2 x
    , pair "s1q3" $ s1q3 x
    , pair "s2q0" $ s2q0 x
    , pair "s2q1" $ s2q1 x
    , pair "s2q2" $ s2q2 x
    , pair "s2q3" $ s2q3 x
    , pair "s2q4" $ s2q4 x
    , pair "s2q5c0" $ s2q5c0 x
    , pair "s2q5c1" $ s2q5c1 x
    , pair "s2q5c2" $ s2q5c2 x
    , pair "s2q5c3" $ s2q5c3 x
    , pair "s2q5c4" $ s2q5c4 x
    , pair "s2q5c5" $ s2q5c5 x
    , pair "s2q5c6" $ s2q5c6 x
    , pair "s2q5c7" $ s2q5c7 x
    , pair "s2q5c8" $ s2q5c8 x
    , pair "s2q5c9" $ s2q5c9 x
    , pair "s2q5c10" $ s2q5c10 x
    , pair "s2q5c11" $ s2q5c11 x
    , pair "s2q5c12" $ s2q5c12 x
    , pair "s2q5c13" $ s2q5c13 x
    , pair "s2q5c14" $ s2q5c14 x
    , pair "s2q5c15" $ s2q5c15 x
    , pair "s2q5c16" $ s2q5c16 x
    , pair "s2q5c17" $ s2q5c17 x
    , pair "s2q5c18" $ s2q5c18 x
    , pair "s2q5c19" $ s2q5c19 x
    , pair "s2q5c20" $ s2q5c20 x
    , pair "s2q5c21" $ s2q5c21 x
    , pair "s2q5c22" $ s2q5c22 x
    , pair "s2q5c23" $ s2q5c23 x
    , pair "s2q5c24" $ s2q5c24 x
    , pair "s2q5c25" $ s2q5c25 x
    , pair "s2q5c26" $ s2q5c26 x
    , pair "s2q5c27" $ s2q5c27 x
    , pair "s2q5c28" $ s2q5c28 x
    , pair "s2q5c29" $ s2q5c29 x
    , pair "s2q5c30" $ s2q5c30 x
    , pair "s2q5c31" $ s2q5c31 x
    , pair "s2q5c32" $ s2q5c32 x
    , pair "s2q5c33" $ s2q5c33 x
    , pair "s2q5c34" $ s2q5c34 x
    , pair "s2q5c35" $ s2q5c35 x
    , pair "s2q5c36" $ s2q5c36 x
    , pair "s2q5c37" $ s2q5c37 x
    , pair "s2q5c38" $ s2q5c38 x
    , pair "s2q5c39" $ s2q5c39 x
    , pair "s2q5c40" $ s2q5c40 x
    , pair "s2q5c41" $ s2q5c41 x
    , pair "s2q5c42" $ s2q5c42 x
    , pair "s2q5c43" $ s2q5c43 x
    , pair "s2q5c44" $ s2q5c44 x
    , pair "s2q5c45" $ s2q5c45 x
    , pair "s2q5c46" $ s2q5c46 x
    , pair "s2q5c47" $ s2q5c47 x
    , pair "s2q5c48" $ s2q5c48 x
    , pair "s2q5c49" $ s2q5c49 x
    , pair "s2q5c50" $ s2q5c50 x
    , pair "s2q5c51" $ s2q5c51 x
    , pair "s2q5c52" $ s2q5c52 x
    , pair "s2q5c53" $ s2q5c53 x
    , pair "s2q5c54" $ s2q5c54 x
    , pair "s2q5c55" $ s2q5c55 x
    , pair "s2q5c56" $ s2q5c56 x
    , pair "s2q5c57" $ s2q5c57 x
    , pair "s2q5c58" $ s2q5c58 x
    , pair "s2q5c59" $ s2q5c59 x
    , pair "s2q5c60" $ s2q5c60 x
    , pair "s2q5c61" $ s2q5c61 x
    , pair "s2q5c62" $ s2q5c62 x
    , pair "s2q5c63" $ s2q5c63 x
    , pair "s2q5c64" $ s2q5c64 x
    , pair "s2q5c65" $ s2q5c65 x
    , pair "s2q5c66" $ s2q5c66 x
    , pair "s2q5c67" $ s2q5c67 x
    , pair "s2q5c68" $ s2q5c68 x
    , pair "s2q5c69" $ s2q5c69 x
    , pair "s2q5c70" $ s2q5c70 x
    , pair "s2q5c71" $ s2q5c71 x
    , pair "s2q5c72" $ s2q5c72 x
    , pair "s2q5c73" $ s2q5c73 x
    , pair "s2q5c74" $ s2q5c74 x
    , pair "s2q5c75" $ s2q5c75 x
    , pair "s2q5c76" $ s2q5c76 x
    , pair "s2q5c77" $ s2q5c77 x
    , pair "s2q5c78" $ s2q5c78 x
    , pair "s2q5c79" $ s2q5c79 x
    , pair "s2q5c80" $ s2q5c80 x
    , pair "s2q5c81" $ s2q5c81 x
    , pair "s2q5c82" $ s2q5c82 x
    , pair "s2q5c83" $ s2q5c83 x
    , pair "s2q5c84" $ s2q5c84 x
    , pair "s2q5c85" $ s2q5c85 x
    , pair "s2q5c86" $ s2q5c86 x
    , pair "s2q5c87" $ s2q5c87 x
    , pair "s2q5c88" $ s2q5c88 x
    , pair "s2q5c89" $ s2q5c89 x
    , pair "s2q5c90" $ s2q5c90 x
    , pair "s2q5c91" $ s2q5c91 x
    , pair "s2q5c92" $ s2q5c92 x
    , pair "s2q5c93" $ s2q5c93 x
    , pair "s2q5c94" $ s2q5c94 x
    , pair "s2q5c95" $ s2q5c95 x
    , pair "s2q5c96" $ s2q5c96 x
    , pair "s2q5c97" $ s2q5c97 x
    , pair "s2q5c98" $ s2q5c98 x
    , pair "s2q5c99" $ s2q5c99 x
    , pair "s2q5c100" $ s2q5c100 x
    , pair "s2q5c101" $ s2q5c101 x
    , pair "s2q5c102" $ s2q5c102 x
    , pair "s2q5c103" $ s2q5c103 x
    , pair "s2q5c104" $ s2q5c104 x
    , pair "s2q5c105" $ s2q5c105 x
    , pair "s2q5c106" $ s2q5c106 x
    , pair "s2q5c107" $ s2q5c107 x
    , pair "s2q5c108" $ s2q5c108 x
    , pair "s2q5c109" $ s2q5c109 x
    , pair "s2q5c110" $ s2q5c110 x
    , pair "s2q5c111" $ s2q5c111 x
    , pair "s2q5c112" $ s2q5c112 x
    , pair "s2q6" $ s2q6 x
    , pair "s3q0" $ s3q0 x
    , pair "s3q1" $ s3q1 x
    , pair "s3q2" $ s3q2 x
    , pair "s3q3" $ s3q3 x
    , pair "s3q4" $ s3q4 x
    , pair "s3q5" $ s3q5 x
    , pair "s3q6" $ s3q6 x
    , pair "s4q0" $ s4q0 x
    , pair "s4q1" $ s4q1 x
    , pair "s5q0" $ s5q0 x
    , pair "s5q1" $ s5q1 x
    , pair "s6q0" $ s6q0 x
    , pair "s6q1" $ s6q1 x
    , pair "s6q2" $ s6q2 x
    , pair "s6q3" $ s6q3 x
    , pair "s6q4" $ s6q4 x
    , pair "s6q5" $ s6q5 x
    , pair "s6q6" $ s6q6 x
    , pair "s6q7" $ s6q7 x
    , pair "s6q8" $ s6q8 x
    , pair "s6q9" $ s6q9 x
    , pair "s6q10" $ s6q10 x
    , pair "s6q11" $ s6q11 x
    , pair "s6q12" $ s6q12 x
    , pair "s6q13" $ s6q13 x
    , pair "s6q14" $ s6q14 x
    , pair "s6q15" $ s6q15 x
    , pair "s6q16" $ s6q16 x
    , pair "s6q17" $ s6q17 x
    , pair "s6q18" $ s6q18 x
    , pair "s6q19" $ s6q19 x
    , pair "s6q20" $ s6q20 x
    , pair "s6q21" $ s6q21 x
    , pair "s6q22" $ s6q22 x
    , pair "s6q23" $ s6q23 x
    , pair "s7q0" $ s7q0 x
    , pair "s7q1" $ s7q1 x
    , pair "s7q2" $ s7q2 x
    , pair "s7q3" $ s7q3 x
    , pair "s7q4" $ s7q4 x
    , pair "s7q5" $ s7q5 x
    , pair "s7q6" $ s7q6 x
    , pair "s7q7" $ s7q7 x
    , pair "s7q8" $ s7q8 x
    , pair "s7q9" $ s7q9 x
    , pair "s7q10" $ s7q10 x
    , pair "s8q0" $ s8q0 x
    , pair "s8q1" $ s8q1 x
    , pair "s9q0" $ s9q0 x
    , pair "s9q1" $ s9q1 x
    ]

instance Csv.DefaultOrdered Response where
  headerOrder = const . Vector.fromList $ fmap fst fields

instance Csv.ToNamedRecord Response where
  toNamedRecord x = Csv.namedRecord $ fmap (\ (n, f) -> Csv.namedField n $ f x) fields

fields :: [(Csv.Name, Response -> Csv.Field)]
fields =
  [ field "startedAt" startedAt
  , field "finishedAt" finishedAt
  , field "s0q0" s0q0
  , field "s0q1" s0q1
  , field "s0q2" s0q2
  , field "s0q3" s0q3
  , field "s0q4" s0q4
  , field "s0q5" s0q5
  , field "s0q6" s0q6
  , field "s0q7" s0q7
  , field "s0q8" s0q8
  , field "s0q9" s0q9
  , field "s0q10" s0q10
  , field "s0q11" s0q11
  , field "s0q12" s0q12
  , field "s1q0" s1q0
  , field "s1q1" s1q1
  , field "s1q2" s1q2
  , field "s1q3" s1q3
  , field "s2q0" s2q0
  , field "s2q1" s2q1
  , field "s2q2" s2q2
  , field "s2q3" s2q3
  , field "s2q4" s2q4
  , field "s2q5c0" s2q5c0
  , field "s2q5c1" s2q5c1
  , field "s2q5c2" s2q5c2
  , field "s2q5c3" s2q5c3
  , field "s2q5c4" s2q5c4
  , field "s2q5c5" s2q5c5
  , field "s2q5c6" s2q5c6
  , field "s2q5c7" s2q5c7
  , field "s2q5c8" s2q5c8
  , field "s2q5c9" s2q5c9
  , field "s2q5c10" s2q5c10
  , field "s2q5c11" s2q5c11
  , field "s2q5c12" s2q5c12
  , field "s2q5c13" s2q5c13
  , field "s2q5c14" s2q5c14
  , field "s2q5c15" s2q5c15
  , field "s2q5c16" s2q5c16
  , field "s2q5c17" s2q5c17
  , field "s2q5c18" s2q5c18
  , field "s2q5c19" s2q5c19
  , field "s2q5c20" s2q5c20
  , field "s2q5c21" s2q5c21
  , field "s2q5c22" s2q5c22
  , field "s2q5c23" s2q5c23
  , field "s2q5c24" s2q5c24
  , field "s2q5c25" s2q5c25
  , field "s2q5c26" s2q5c26
  , field "s2q5c27" s2q5c27
  , field "s2q5c28" s2q5c28
  , field "s2q5c29" s2q5c29
  , field "s2q5c30" s2q5c30
  , field "s2q5c31" s2q5c31
  , field "s2q5c32" s2q5c32
  , field "s2q5c33" s2q5c33
  , field "s2q5c34" s2q5c34
  , field "s2q5c35" s2q5c35
  , field "s2q5c36" s2q5c36
  , field "s2q5c37" s2q5c37
  , field "s2q5c38" s2q5c38
  , field "s2q5c39" s2q5c39
  , field "s2q5c40" s2q5c40
  , field "s2q5c41" s2q5c41
  , field "s2q5c42" s2q5c42
  , field "s2q5c43" s2q5c43
  , field "s2q5c44" s2q5c44
  , field "s2q5c45" s2q5c45
  , field "s2q5c46" s2q5c46
  , field "s2q5c47" s2q5c47
  , field "s2q5c48" s2q5c48
  , field "s2q5c49" s2q5c49
  , field "s2q5c50" s2q5c50
  , field "s2q5c51" s2q5c51
  , field "s2q5c52" s2q5c52
  , field "s2q5c53" s2q5c53
  , field "s2q5c54" s2q5c54
  , field "s2q5c55" s2q5c55
  , field "s2q5c56" s2q5c56
  , field "s2q5c57" s2q5c57
  , field "s2q5c58" s2q5c58
  , field "s2q5c59" s2q5c59
  , field "s2q5c60" s2q5c60
  , field "s2q5c61" s2q5c61
  , field "s2q5c62" s2q5c62
  , field "s2q5c63" s2q5c63
  , field "s2q5c64" s2q5c64
  , field "s2q5c65" s2q5c65
  , field "s2q5c66" s2q5c66
  , field "s2q5c67" s2q5c67
  , field "s2q5c68" s2q5c68
  , field "s2q5c69" s2q5c69
  , field "s2q5c70" s2q5c70
  , field "s2q5c71" s2q5c71
  , field "s2q5c72" s2q5c72
  , field "s2q5c73" s2q5c73
  , field "s2q5c74" s2q5c74
  , field "s2q5c75" s2q5c75
  , field "s2q5c76" s2q5c76
  , field "s2q5c77" s2q5c77
  , field "s2q5c78" s2q5c78
  , field "s2q5c79" s2q5c79
  , field "s2q5c80" s2q5c80
  , field "s2q5c81" s2q5c81
  , field "s2q5c82" s2q5c82
  , field "s2q5c83" s2q5c83
  , field "s2q5c84" s2q5c84
  , field "s2q5c85" s2q5c85
  , field "s2q5c86" s2q5c86
  , field "s2q5c87" s2q5c87
  , field "s2q5c88" s2q5c88
  , field "s2q5c89" s2q5c89
  , field "s2q5c90" s2q5c90
  , field "s2q5c91" s2q5c91
  , field "s2q5c92" s2q5c92
  , field "s2q5c93" s2q5c93
  , field "s2q5c94" s2q5c94
  , field "s2q5c95" s2q5c95
  , field "s2q5c96" s2q5c96
  , field "s2q5c97" s2q5c97
  , field "s2q5c98" s2q5c98
  , field "s2q5c99" s2q5c99
  , field "s2q5c100" s2q5c100
  , field "s2q5c101" s2q5c101
  , field "s2q5c102" s2q5c102
  , field "s2q5c103" s2q5c103
  , field "s2q5c104" s2q5c104
  , field "s2q5c105" s2q5c105
  , field "s2q5c106" s2q5c106
  , field "s2q5c107" s2q5c107
  , field "s2q5c108" s2q5c108
  , field "s2q5c109" s2q5c109
  , field "s2q5c110" s2q5c110
  , field "s2q5c111" s2q5c111
  , field "s2q5c112" s2q5c112
  , field "s2q6" s2q6
  , field "s3q0" s3q0
  , field "s3q1" s3q1
  , field "s3q2" s3q2
  , field "s3q3" s3q3
  , field "s3q4" s3q4
  , field "s3q5" s3q5
  , field "s3q6" s3q6
  , field "s4q0" s4q0
  , field "s4q1" s4q1
  , field "s5q0" s5q0
  , field "s5q1" s5q1
  , field "s6q0" s6q0
  , field "s6q1" s6q1
  , field "s6q2" s6q2
  , field "s6q3" s6q3
  , field "s6q4" s6q4
  , field "s6q5" s6q5
  , field "s6q6" s6q6
  , field "s6q7" s6q7
  , field "s6q8" s6q8
  , field "s6q9" s6q9
  , field "s6q10" s6q10
  , field "s6q11" s6q11
  , field "s6q12" s6q12
  , field "s6q13" s6q13
  , field "s6q14" s6q14
  , field "s6q15" s6q15
  , field "s6q16" s6q16
  , field "s6q17" s6q17
  , field "s6q18" s6q18
  , field "s6q19" s6q19
  , field "s6q20" s6q20
  , field "s6q21" s6q21
  , field "s6q22" s6q22
  , field "s6q23" s6q23
  , field "s7q0" s7q0
  , field "s7q1" s7q1
  , field "s7q2" s7q2
  , field "s7q3" s7q3
  , field "s7q4" s7q4
  , field "s7q5" s7q5
  , field "s7q6" s7q6
  , field "s7q7" s7q7
  , field "s7q8" s7q8
  , field "s7q9" s7q9
  , field "s7q10" s7q10
  , field "s8q0" s8q0
  , field "s8q1" s8q1
  , field "s9q0" s9q0
  , field "s9q1" s9q1
  ]

required :: Aeson.FromJSON a => Aeson.Object -> String -> Aeson.Parser a
required object key = object Aeson..: String.fromString key

optional :: Aeson.FromJSON a => Aeson.Object -> String -> Aeson.Parser (Maybe a)
optional object key = object Aeson..:? String.fromString key

withDefault :: a -> Aeson.Parser (Maybe a) -> Aeson.Parser a
withDefault = flip (Aeson..!=)

pair :: Aeson.ToJSON a => String -> a -> Aeson.Pair
pair key value = String.fromString key Aeson..= value

field :: Csv.ToField b => String -> (a -> b) -> (Csv.Name, a -> Csv.Field)
field name f = (Text.encodeUtf8 $ Text.pack name, Csv.toField . f)
