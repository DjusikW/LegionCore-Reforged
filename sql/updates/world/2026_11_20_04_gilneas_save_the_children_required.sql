-- Duskhaven: 14368 "Save the Children!" could be skipped. Its targets (children 36287-36289, phase 2048) are seen only
-- through aura 68480, which ends when 14386 "Leader of the Pack" is rewarded; a player who turned in 14386 first kept
-- 14368 in the log for good (seen with two bots). In the Cataclysm 4.3.4 DB 14368, 14369 and 14382 form an each-from-all
-- group that 14386 needs. Here the chain is 14369 -> 14382 -> 14386, so 14368 and 14382 share the group: 14386 is
-- offered only when both are rewarded.
UPDATE `quest_template_addon` SET `ExclusiveGroup` = -14382 WHERE `ID` IN (14368, 14382);
