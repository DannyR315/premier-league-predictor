-- Supabase provisions a public REST/GraphQL API in front of this database,
-- independent of how our own app connects to it — by default every table
-- in the `public` schema is queryable/writable by anyone with the project
-- URL (via the `anon`/`authenticated` Postgres roles) unless Row-Level
-- Security is enabled. This app never uses Supabase's client SDK or that
-- API surface at all; access is meant to happen exclusively through our
-- own Next.js app via Prisma.
--
-- Enabling RLS with zero policies makes every table default-deny for every
-- role except the table owner. Our app connects as `postgres` (the owner
-- of every table here), and Postgres never applies RLS to the owner
-- regardless of policies — so this closes the public API exposure
-- entirely without requiring any policies or affecting the app at all.

ALTER TABLE "User" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Competition" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Season" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Club" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "ClubSeason" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Manager" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "QuestionDefinition" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "SeasonQuestion" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Prediction" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "PredictionAnswer" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "PredictionAnswerClub" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "SeasonQuestionResult" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "SeasonQuestionResultClub" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "CommunityRating" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "ScoringResult" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Reaction" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Quote" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "_prisma_migrations" ENABLE ROW LEVEL SECURITY;
