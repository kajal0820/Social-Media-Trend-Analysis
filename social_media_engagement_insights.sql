USE mydatabase;
SHOW TABLES;

#1.Top 10 Hashtags by Total Engagement
SELECT Hashtag,
       SUM(Likes + Shares + Comments) AS Total_Engagement   #Conclusion: Shows the most viral hashtags.
FROM cleaned_viral_social_media_trends
GROUP BY Hashtag
ORDER BY Total_Engagement DESC
LIMIT 10;

##2.Platform-wise Total Engagement
SELECT Platform,
       SUM(Likes + Shares + Comments) AS Total_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Platform
ORDER BY Total_Engagement DESC;  #Conclusion: Reveals which platform drives maximum engagement.

##3.Average Engagement by Content Type
SELECT Content_Type,
       AVG(Likes + Shares + Comments) AS Avg_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Content_Type
ORDER BY Avg_Engagement DESC;   #Conclusion: Helps understand why videos/images/text perform differently.

#4.Top Regions by Engagement
SELECT Region,
       SUM(Likes + Shares + Comments) AS Total_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Region
ORDER BY Total_Engagement DESC
LIMIT 10;             #Conclusion: Identifies regions with the highest audience activity.

##5.Top 10 Viral Posts
SELECT Post_ID, Platform, Hashtag,
       (Likes + Shares + Comments) AS Total_Engagement
FROM cleaned_viral_social_media_trends
ORDER BY Total_Engagement DESC
LIMIT 10;    #Conclusion: These posts achieved the highest virality.

##6.Engagement Category Distribution (High/Medium/Low)
SELECT Engagement_Level, COUNT(*) AS Count_of_Posts
FROM cleaned_viral_social_media_trends
GROUP BY Engagement_Level;   #Conclusion: Shows how many posts are labelled high, medium, low.

##7.Shows content preference accross region
SELECT Content_Type, Region,
       SUM(Likes + Shares + Comments) AS Total_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Content_Type, Region
ORDER BY Total_Engagement DESC;  #Conclusion: Reveals content preferences across regions.

#8.Most Viral Hashtags for High Engagement Posts
SELECT Hashtag,
       AVG(Likes + Shares + Comments) AS Avg_Engagement
FROM cleaned_viral_social_media_trends
WHERE Engagement_Level = 'High'
GROUP BY Hashtag
ORDER BY Avg_Engagement DESC
LIMIT 10;    #Conclusion: Shows hashtags influencers used to get high engagement.

##9.Platform-wise Average Engagement
SELECT Platform,
       AVG(Likes + Shares + Comments) AS Avg_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Platform
ORDER BY Avg_Engagement DESC;   #Conclusion: Shows which platform gives best engagement per post.

##10.Trending Content Types (by Hashtag)
SELECT Hashtag, Content_Type,
       SUM(Likes + Shares + Comments) AS Total_Engagement
FROM cleaned_viral_social_media_trends
GROUP BY Hashtag, Content_Type
ORDER BY Total_Engagement DESC
LIMIT 10;                        #Conclusion: Shows which type of content makes a hashtag go viral.



