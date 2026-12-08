-- 數學闖關網站資料庫結構與初始資料 (為歡「幾何」- 正三角形五連方塊)
CREATE DATABASE IF NOT EXISTS math_pentiamonds CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE math_pentiamonds;

-- 1. 關卡基本資訊表
CREATE TABLE IF NOT EXISTS stations (
    station_id INT AUTO_INCREMENT PRIMARY KEY,
    domain VARCHAR(50) NOT NULL COMMENT '關卡領域',
    topic VARCHAR(100) NOT NULL COMMENT '關卡主題',
    station_name VARCHAR(100) NOT NULL COMMENT '關卡名稱',
    hosts VARCHAR(100) NOT NULL COMMENT '關主',
    teaching_aid VARCHAR(200) NOT NULL COMMENT '教具',
    rules TEXT NOT NULL COMMENT '關卡規則',
    reflection TEXT COMMENT '闖關作業歷程與心得',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. 關主互動台詞表
CREATE TABLE IF NOT EXISTS dialogues (
    dialogue_id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    stage ENUM('pre_challenge', 'success', 'failure') NOT NULL COMMENT '觸發時機',
    stage_label VARCHAR(50) NOT NULL COMMENT '時機名稱',
    content TEXT NOT NULL COMMENT '台詞內容',
    FOREIGN KEY (station_id) REFERENCES stations(station_id) ON DELETE CASCADE
);

-- 3. 題目難度分級表
CREATE TABLE IF NOT EXISTS challenges (
    challenge_id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    main_level ENUM('初級', '高級', '挑戰') NOT NULL COMMENT '主難度等級',
    sub_level VARCHAR(100) NOT NULL COMMENT '細分題型階段',
    task_description TEXT NOT NULL COMMENT '題目任務說明',
    sort_order INT NOT NULL DEFAULT 1,
    FOREIGN KEY (station_id) REFERENCES stations(station_id) ON DELETE CASCADE
);

-- 4. 學生闖關紀錄表 (供現場或線上互動記錄使用)
CREATE TABLE IF NOT EXISTS player_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    player_name VARCHAR(100) NOT NULL COMMENT '闖關者姓名/座號',
    station_id INT NOT NULL,
    challenge_id INT NOT NULL,
    is_passed BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否過關',
    clear_time_seconds INT COMMENT '通關秒數',
    played_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (station_id) REFERENCES stations(station_id),
    FOREIGN KEY (challenge_id) REFERENCES challenges(challenge_id)
);

-- 插入預設資料
INSERT INTO stations (station_id, domain, topic, station_name, hosts, teaching_aid, rules, reflection)
VALUES (
    1,
    '數學',
    '五連方塊(正三角形)',
    '為歡「幾何」',
    '劉恩秀、趙家怡',
    '正三角形積木（五連方塊）',
    '學生需利用記憶力與幾何空間概念，在觀察題目圖卡或提示後，找出或拼出對應的積木組合，依難易度分為初級、高級、挑戰三個等級，答對即可通關。',
    '說到數學闖關，我立刻聯想到叮噹老師曾介紹的數學教具——正三角形五連方塊。於是翻出當時的講義，針對老師原本的教學方式做了一些改編。這款闖關遊戲過去我們也曾讓大學生體驗過，有些題目難度可能會有過高的情況，因此這次我們汲取先前的經驗，調降整體難度並讓題目更有階段性，期望能藉此引導小學生接觸不一樣的數學方塊。'
);

INSERT INTO dialogues (station_id, stage, stage_label, content) VALUES
(1, 'pre_challenge', '闖關前', '各位客官看好啦，這次我們攤位迎來了一個艱難的謎底，需要你們優秀的視覺記憶。仔細觀察現場留下的線索圖卡，找出正確的正三角形積木拼塊，把謎底揭開吧！'),
(1, 'success', '闖關成功', '完美的推理！多虧聰明的你將這次任務順利破解，可以繼續進行闖關任務啦。'),
(1, 'failure', '闖關失敗', '嗯……線索好像遺漏了一角！可以多注意細節與顏色的形狀變化，下次我們一定能揭開謎底！');

INSERT INTO challenges (station_id, main_level, sub_level, task_description, sort_order) VALUES
(1, '初級', '低（對應圖卡／選積木）', '抽1張圖卡（無顏色區分），找到對應積木', 1),
(1, '初級', '中（對應找出積木／辨識）', '展示完整(12個組合積木)純白底圖圈兩個指定圖形、展示12個實體積木組合讓學生找出是哪兩個（純白有格線圖紙）', 2),
(1, '初級', '高（對應圖形拼組）', '留下十個積木(五組)的底圖(無顏色)，老師示範兩組，學生完成剩下三組', 3),
(1, '高級', '低（對應圖卡／選積木）', '給出另一對應積木，及六個正三角形積木，讓學生拼出形狀', 4),
(1, '高級', '中（對應找出積木／辨識）', '找兩個積木後拼出指定組合形狀', 5),
(1, '高級', '高（對應圖形拼組）', '給予有顏色的底圖提示，讓玩家找出剩下2個沒出現的積木，並組合出積木圖形，拼到最後一個題目裡', 6),
(1, '挑戰', '低（對應圖卡／選積木）', '出示底圖(無顏色)，讓學生拼出一組圖（有各自粗框裡面白色的圖紙）', 7),
(1, '挑戰', '中（對應找出積木／辨識）', '給這兩個積木組成的底圖(無顏色)，讓學生試著拼出', 8),
(1, '挑戰', '高（對應圖形拼組）', '學生對決-再給一張12組合都能擺下的題目圖紙，讓他們試著拼拼看，並比賽', 9);
