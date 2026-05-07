USE `mfadb`;

INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 12:03:55', '192.168.1.216', 'Mock Agent', 'fp_954', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-26 12:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 10:11:55', '192.168.1.217', 'Mock Agent', 'fp_954', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-21 10:11:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 17:47:55', '192.168.1.125', 'Mock Agent', 'fp_853', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-14 17:47:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 04:48:55', '192.168.1.55', 'Mock Agent', 'fp_883', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-12 04:48:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 03:33:55', '192.168.1.17', 'Mock Agent', 'fp_959', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-03 03:33:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 04:59:55', '192.168.1.55', 'Mock Agent', 'fp_844', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-14 04:59:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-23 09:43:55', '192.168.1.234', 'Mock Agent', 'fp_261', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-23 09:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 00:54:55', '192.168.1.107', 'Mock Agent', 'fp_445', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-25 00:54:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 16:44:55', '192.168.1.235', 'Mock Agent', 'fp_742', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-03 16:44:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 11:55:55', '192.168.1.198', 'Mock Agent', 'fp_231', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 11:55:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-05 00:58:55', '192.168.1.118', 'Mock Agent', 'fp_931', 'Computer', 'Edge', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-05 00:58:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 21:15:55', '192.168.1.49', 'Mock Agent', 'fp_969', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-14 21:15:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 07:52:55', '192.168.1.112', 'Mock Agent', 'fp_241', 'Computer', 'Safari', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 07:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 11:39:55', '192.168.1.69', 'Mock Agent', 'fp_967', 'Computer', 'Edge', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-05 11:39:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 00:49:55', '192.168.1.165', 'Mock Agent', 'fp_187', 'Computer', 'Safari', 'Linux', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-06 00:49:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 19:48:55', '192.168.1.202', 'Mock Agent', 'fp_735', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 19:48:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 10:16:55', '192.168.1.197', 'Mock Agent', 'fp_474', 'Computer', 'Edge', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-04 10:16:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 00:56:55', '192.168.1.219', 'Mock Agent', 'fp_377', 'Computer', 'Edge', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-01 00:56:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 06:58:55', '192.168.1.123', 'Mock Agent', 'fp_541', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-11 06:58:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-05 23:15:55', '192.168.1.115', 'Mock Agent', 'fp_964', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-05 23:15:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-16 01:27:55', '192.168.1.111', 'Mock Agent', 'fp_289', 'Computer', 'Safari', 'Android', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-16 01:27:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 15:26:55', '192.168.1.216', 'Mock Agent', 'fp_342', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 15:26:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-23 11:39:55', '192.168.1.120', 'Mock Agent', 'fp_512', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-23 11:39:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 12:28:55', '192.168.1.44', 'Mock Agent', 'fp_267', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-02 12:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 19:02:55', '192.168.1.133', 'Mock Agent', 'fp_826', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 19:02:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 01:13:55', '192.168.1.19', 'Mock Agent', 'fp_395', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-08 01:13:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 17:11:55', '192.168.1.136', 'Mock Agent', 'fp_497', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 17:11:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 19:43:55', '192.168.1.137', 'Mock Agent', 'fp_941', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-24 19:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 11:50:55', '192.168.1.90', 'Mock Agent', 'fp_982', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-05-01 11:50:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 20:02:55', '192.168.1.207', 'Mock Agent', 'fp_214', 'Computer', 'Safari', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-17 20:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 16:43:55', '192.168.1.240', 'Mock Agent', 'fp_993', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-05-06 16:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 17:04:55', '192.168.1.123', 'Mock Agent', 'fp_418', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-19 17:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 14:34:55', '192.168.1.92', 'Mock Agent', 'fp_138', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-24 14:34:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 01:09:55', '192.168.1.148', 'Mock Agent', 'fp_250', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-08 01:09:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 10:37:55', '192.168.1.169', 'Mock Agent', 'fp_786', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-15 10:37:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-21 16:37:55', '192.168.1.63', 'Mock Agent', 'fp_516', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-21 16:37:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-04 05:06:55', '192.168.1.209', 'Mock Agent', 'fp_625', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 05:06:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-06 15:30:55', '192.168.1.175', 'Mock Agent', 'fp_472', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-06 15:30:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 00:39:55', '192.168.1.157', 'Mock Agent', 'fp_880', 'Computer', 'Firefox', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-26 00:39:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 21:28:55', '192.168.1.61', 'Mock Agent', 'fp_118', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-23 21:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-27 03:33:55', '192.168.1.73', 'Mock Agent', 'fp_400', 'Computer', 'Edge', 'Android', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-27 03:33:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 03:41:55', '192.168.1.143', 'Mock Agent', 'fp_521', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-02 03:41:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 13:15:55', '192.168.1.146', 'Mock Agent', 'fp_872', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-27 13:15:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 22:55:55', '192.168.1.63', 'Mock Agent', 'fp_368', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-22 22:55:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 16:50:55', '192.168.1.166', 'Mock Agent', 'fp_912', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 16:50:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 20:02:55', '192.168.1.252', 'Mock Agent', 'fp_925', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-21 20:02:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 11:47:55', '192.168.1.151', 'Mock Agent', 'fp_909', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-01 11:47:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 12:33:55', '192.168.1.248', 'Mock Agent', 'fp_836', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-14 12:33:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 18:54:55', '192.168.1.168', 'Mock Agent', 'fp_607', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 18:54:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-16 13:04:55', '192.168.1.91', 'Mock Agent', 'fp_566', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-16 13:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 06:59:55', '192.168.1.201', 'Mock Agent', 'fp_169', 'Computer', 'Firefox', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-15 06:59:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-08 19:27:55', '192.168.1.242', 'Mock Agent', 'fp_517', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 19:27:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 11:59:55', '192.168.1.235', 'Mock Agent', 'fp_383', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-05 11:59:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 00:14:55', '192.168.1.7', 'Mock Agent', 'fp_970', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-22 00:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 05:02:55', '192.168.1.171', 'Mock Agent', 'fp_994', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-12 05:02:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 01:29:55', '192.168.1.255', 'Mock Agent', 'fp_264', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-15 01:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 19:49:55', '192.168.1.161', 'Mock Agent', 'fp_217', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 19:49:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 16:05:55', '192.168.1.47', 'Mock Agent', 'fp_767', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-06 16:05:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 15:58:55', '192.168.1.38', 'Mock Agent', 'fp_679', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 15:58:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 04:38:55', '192.168.1.132', 'Mock Agent', 'fp_451', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-15 04:38:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 09:30:55', '192.168.1.98', 'Mock Agent', 'fp_414', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-02 09:30:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 13:55:55', '192.168.1.217', 'Mock Agent', 'fp_677', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-23 13:55:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 14:18:55', '192.168.1.213', 'Mock Agent', 'fp_411', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 14:18:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-25 04:19:55', '192.168.1.249', 'Mock Agent', 'fp_315', 'Computer', 'Safari', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-25 04:19:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-05 22:46:55', '192.168.1.131', 'Mock Agent', 'fp_424', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-05 22:46:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 14:21:55', '192.168.1.110', 'Mock Agent', 'fp_140', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-14 14:21:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-16 01:37:55', '192.168.1.109', 'Mock Agent', 'fp_521', 'Computer', 'Chrome', 'Linux', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-16 01:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 06:26:55', '192.168.1.231', 'Mock Agent', 'fp_488', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 06:26:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 09:55:55', '192.168.1.71', 'Mock Agent', 'fp_165', 'Computer', 'Chrome', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-05 09:55:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 11:22:55', '192.168.1.124', 'Mock Agent', 'fp_815', 'Computer', 'Safari', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-23 11:22:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 20:14:55', '192.168.1.31', 'Mock Agent', 'fp_986', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-25 20:14:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 06:01:55', '192.168.1.62', 'Mock Agent', 'fp_543', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-09 06:01:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 15:09:55', '192.168.1.134', 'Mock Agent', 'fp_104', 'Computer', 'Firefox', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-20 15:09:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-25 20:20:55', '192.168.1.162', 'Mock Agent', 'fp_395', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-25 20:20:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 08:35:55', '192.168.1.21', 'Mock Agent', 'fp_206', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-06 08:35:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 14:02:55', '192.168.1.41', 'Mock Agent', 'fp_387', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 14:02:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-23 05:01:55', '192.168.1.26', 'Mock Agent', 'fp_680', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-23 05:01:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 01:08:55', '192.168.1.56', 'Mock Agent', 'fp_465', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-12 01:08:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 04:52:55', '192.168.1.185', 'Mock Agent', 'fp_193', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-29 04:52:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 02:01:55', '192.168.1.222', 'Mock Agent', 'fp_117', 'Computer', 'Safari', 'Android', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-24 02:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 08:18:55', '192.168.1.183', 'Mock Agent', 'fp_210', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-18 08:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-06 13:50:55', '192.168.1.242', 'Mock Agent', 'fp_179', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-06 13:50:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 22:33:55', '192.168.1.119', 'Mock Agent', 'fp_613', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 22:33:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 00:10:55', '192.168.1.56', 'Mock Agent', 'fp_988', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-02 00:10:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 22:14:55', '192.168.1.26', 'Mock Agent', 'fp_686', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-24 22:14:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 04:51:55', '192.168.1.230', 'Mock Agent', 'fp_133', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-06 04:51:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 06:29:55', '192.168.1.118', 'Mock Agent', 'fp_814', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-26 06:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 19:05:55', '192.168.1.244', 'Mock Agent', 'fp_883', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-12 19:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 09:16:55', '192.168.1.180', 'Mock Agent', 'fp_570', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-28 09:16:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 02:03:55', '192.168.1.215', 'Mock Agent', 'fp_701', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-09 02:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 01:21:55', '192.168.1.70', 'Mock Agent', 'fp_733', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-26 01:21:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 15:46:55', '192.168.1.215', 'Mock Agent', 'fp_712', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-10 15:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-10 20:19:55', '192.168.1.161', 'Mock Agent', 'fp_970', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-10 20:19:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 19:32:55', '192.168.1.58', 'Mock Agent', 'fp_914', 'Computer', 'Safari', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 19:32:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 20:36:55', '192.168.1.180', 'Mock Agent', 'fp_697', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-27 20:36:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-05 04:40:55', '192.168.1.57', 'Mock Agent', 'fp_617', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-05 04:40:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 07:35:55', '192.168.1.155', 'Mock Agent', 'fp_240', 'Computer', 'Edge', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-28 07:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 06:47:55', '192.168.1.208', 'Mock Agent', 'fp_785', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-23 06:47:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 01:46:55', '192.168.1.193', 'Mock Agent', 'fp_932', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-19 01:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 00:32:55', '192.168.1.56', 'Mock Agent', 'fp_522', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-05-03 00:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-26 05:07:55', '192.168.1.77', 'Mock Agent', 'fp_375', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 05:07:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 18:16:55', '192.168.1.103', 'Mock Agent', 'fp_261', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-24 18:16:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 09:10:55', '192.168.1.160', 'Mock Agent', 'fp_515', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-21 09:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 00:11:55', '192.168.1.178', 'Mock Agent', 'fp_768', 'Computer', 'Edge', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-24 00:11:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 06:08:55', '192.168.1.185', 'Mock Agent', 'fp_708', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-24 06:08:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 23:17:55', '192.168.1.108', 'Mock Agent', 'fp_661', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-23 23:17:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-24 14:02:55', '192.168.1.148', 'Mock Agent', 'fp_622', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-24 14:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 11:05:55', '192.168.1.195', 'Mock Agent', 'fp_270', 'Computer', 'Edge', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-09 11:05:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 21:16:55', '192.168.1.166', 'Mock Agent', 'fp_550', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-06 21:16:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 22:09:55', '192.168.1.53', 'Mock Agent', 'fp_318', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-29 22:09:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 14:35:55', '192.168.1.162', 'Mock Agent', 'fp_824', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 14:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 22:34:55', '192.168.1.35', 'Mock Agent', 'fp_811', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-29 22:34:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 07:10:55', '192.168.1.240', 'Mock Agent', 'fp_537', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 07:10:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 03:18:55', '192.168.1.149', 'Mock Agent', 'fp_849', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-12 03:18:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 17:12:55', '192.168.1.141', 'Mock Agent', 'fp_294', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-09 17:12:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 10:54:55', '192.168.1.67', 'Mock Agent', 'fp_610', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-25 10:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 00:54:55', '192.168.1.201', 'Mock Agent', 'fp_924', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-07 00:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 11:02:55', '192.168.1.168', 'Mock Agent', 'fp_639', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-12 11:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 07:41:55', '192.168.1.68', 'Mock Agent', 'fp_746', 'Computer', 'Edge', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-17 07:41:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-10 20:21:55', '192.168.1.59', 'Mock Agent', 'fp_865', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-10 20:21:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-25 08:05:55', '192.168.1.190', 'Mock Agent', 'fp_943', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-25 08:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 02:27:55', '192.168.1.226', 'Mock Agent', 'fp_453', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-05-01 02:27:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 06:52:55', '192.168.1.30', 'Mock Agent', 'fp_142', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 06:52:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 01:14:55', '192.168.1.115', 'Mock Agent', 'fp_569', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-26 01:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 09:16:55', '192.168.1.233', 'Mock Agent', 'fp_765', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-29 09:16:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 15:05:55', '192.168.1.61', 'Mock Agent', 'fp_924', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-05-06 15:05:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 03:54:55', '192.168.1.68', 'Mock Agent', 'fp_283', 'Computer', 'Edge', 'Android', 'BLOCKED', 95, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-05-06 03:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 14:10:55', '192.168.1.208', 'Mock Agent', 'fp_775', 'Computer', 'Safari', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-21 14:10:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-16 04:31:55', '192.168.1.210', 'Mock Agent', 'fp_163', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-16 04:31:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 05:34:55', '192.168.1.152', 'Mock Agent', 'fp_623', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-05-02 05:34:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 16:33:55', '192.168.1.53', 'Mock Agent', 'fp_906', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-21 16:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 04:22:55', '192.168.1.98', 'Mock Agent', 'fp_248', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-19 04:22:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 13:20:55', '192.168.1.135', 'Mock Agent', 'fp_758', 'Computer', 'Safari', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-05 13:20:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 04:31:55', '192.168.1.153', 'Mock Agent', 'fp_328', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-02 04:31:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 18:44:55', '192.168.1.127', 'Mock Agent', 'fp_691', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-27 18:44:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 10:59:55', '192.168.1.41', 'Mock Agent', 'fp_264', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-05 10:59:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 00:57:55', '192.168.1.94', 'Mock Agent', 'fp_469', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-05-04 00:57:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 09:06:55', '192.168.1.103', 'Mock Agent', 'fp_586', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-25 09:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 11:58:55', '192.168.1.228', 'Mock Agent', 'fp_139', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 11:58:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 01:07:55', '192.168.1.226', 'Mock Agent', 'fp_418', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-27 01:07:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-18 20:58:55', '192.168.1.3', 'Mock Agent', 'fp_260', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-18 20:58:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 20:12:55', '192.168.1.228', 'Mock Agent', 'fp_142', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-21 20:12:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 08:24:55', '192.168.1.194', 'Mock Agent', 'fp_761', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-24 08:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 09:25:55', '192.168.1.26', 'Mock Agent', 'fp_274', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-26 09:25:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 06:11:55', '192.168.1.212', 'Mock Agent', 'fp_751', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-27 06:11:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 21:22:55', '192.168.1.248', 'Mock Agent', 'fp_995', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-27 21:22:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 04:03:55', '192.168.1.41', 'Mock Agent', 'fp_506', 'Computer', 'Safari', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-17 04:03:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 09:50:55', '192.168.1.16', 'Mock Agent', 'fp_463', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-21 09:50:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 22:16:55', '192.168.1.233', 'Mock Agent', 'fp_589', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-15 22:16:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 15:04:55', '192.168.1.76', 'Mock Agent', 'fp_181', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-17 15:04:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 07:05:55', '192.168.1.13', 'Mock Agent', 'fp_533', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-11 07:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 16:38:55', '192.168.1.206', 'Mock Agent', 'fp_814', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-12 16:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 05:13:55', '192.168.1.143', 'Mock Agent', 'fp_707', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-26 05:13:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 06:02:55', '192.168.1.158', 'Mock Agent', 'fp_151', 'Computer', 'Safari', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-26 06:02:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-07 08:21:55', '192.168.1.248', 'Mock Agent', 'fp_602', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-07 08:21:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 00:14:55', '192.168.1.105', 'Mock Agent', 'fp_765', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-13 00:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 03:53:55', '192.168.1.249', 'Mock Agent', 'fp_215', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-13 03:53:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 01:55:55', '192.168.1.143', 'Mock Agent', 'fp_589', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-05-01 01:55:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 14:48:55', '192.168.1.171', 'Mock Agent', 'fp_306', 'Computer', 'Safari', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-28 14:48:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 02:21:55', '192.168.1.127', 'Mock Agent', 'fp_182', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-05-04 02:21:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 10:04:55', '192.168.1.20', 'Mock Agent', 'fp_359', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-07 10:04:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 20:23:55', '192.168.1.239', 'Mock Agent', 'fp_437', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-18 20:23:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 17:15:55', '192.168.1.227', 'Mock Agent', 'fp_918', 'Computer', 'Safari', 'Windows', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-05-01 17:15:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-22 02:47:55', '192.168.1.65', 'Mock Agent', 'fp_206', 'Computer', 'Safari', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-22 02:47:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-10 03:11:55', '192.168.1.107', 'Mock Agent', 'fp_832', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-10 03:11:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 11:01:55', '192.168.1.75', 'Mock Agent', 'fp_591', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-11 11:01:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-10 20:45:55', '192.168.1.173', 'Mock Agent', 'fp_793', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-10 20:45:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 01:47:55', '192.168.1.19', 'Mock Agent', 'fp_847', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-19 01:47:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-07 23:22:55', '192.168.1.3', 'Mock Agent', 'fp_362', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-07 23:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 07:04:55', '192.168.1.84', 'Mock Agent', 'fp_180', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-17 07:04:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-08 20:25:55', '192.168.1.169', 'Mock Agent', 'fp_363', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-08 20:25:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 08:24:55', '192.168.1.169', 'Mock Agent', 'fp_438', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 08:24:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-20 12:32:55', '192.168.1.160', 'Mock Agent', 'fp_505', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-20 12:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 02:06:55', '192.168.1.81', 'Mock Agent', 'fp_623', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-29 02:06:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 06:20:55', '192.168.1.160', 'Mock Agent', 'fp_907', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-07 06:20:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 20:31:55', '192.168.1.123', 'Mock Agent', 'fp_519', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-19 20:31:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 08:45:55', '192.168.1.17', 'Mock Agent', 'fp_792', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-02 08:45:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 21:25:55', '192.168.1.215', 'Mock Agent', 'fp_537', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-24 21:25:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 10:04:55', '192.168.1.222', 'Mock Agent', 'fp_509', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-05-02 10:04:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 15:49:55', '192.168.1.35', 'Mock Agent', 'fp_903', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-22 15:49:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 03:27:55', '192.168.1.253', 'Mock Agent', 'fp_850', 'Computer', 'Edge', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-30 03:27:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 18:34:55', '192.168.1.49', 'Mock Agent', 'fp_107', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-27 18:34:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 04:22:55', '192.168.1.18', 'Mock Agent', 'fp_419', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-05-04 04:22:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-07 19:52:55', '192.168.1.205', 'Mock Agent', 'fp_205', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-07 19:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 16:38:55', '192.168.1.189', 'Mock Agent', 'fp_384', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-08 16:38:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-10 16:23:55', '192.168.1.140', 'Mock Agent', 'fp_860', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-10 16:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 23:40:55', '192.168.1.126', 'Mock Agent', 'fp_532', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-19 23:40:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 04:22:55', '192.168.1.8', 'Mock Agent', 'fp_605', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-05-04 04:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 03:06:55', '192.168.1.95', 'Mock Agent', 'fp_622', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-05 03:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 13:40:55', '192.168.1.101', 'Mock Agent', 'fp_885', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-24 13:40:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 09:33:55', '192.168.1.146', 'Mock Agent', 'fp_647', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-30 09:33:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 02:35:55', '192.168.1.223', 'Mock Agent', 'fp_529', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-23 02:35:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-18 06:40:55', '192.168.1.219', 'Mock Agent', 'fp_304', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-18 06:40:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 05:34:55', '192.168.1.78', 'Mock Agent', 'fp_123', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-03 05:34:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 17:04:55', '192.168.1.121', 'Mock Agent', 'fp_858', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-09 17:04:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 17:34:55', '192.168.1.252', 'Mock Agent', 'fp_192', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 17:34:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 20:45:55', '192.168.1.96', 'Mock Agent', 'fp_233', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-14 20:45:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 12:55:55', '192.168.1.238', 'Mock Agent', 'fp_835', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-05 12:55:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 12:52:55', '192.168.1.65', 'Mock Agent', 'fp_204', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-21 12:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 11:31:55', '192.168.1.193', 'Mock Agent', 'fp_369', 'Computer', 'Firefox', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-03 11:31:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 04:22:55', '192.168.1.71', 'Mock Agent', 'fp_141', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-29 04:22:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 01:10:55', '192.168.1.240', 'Mock Agent', 'fp_812', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 35, 0, 2, 'Login at unusual hours, 2 recent failed login attempts', '2026-04-16 01:10:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 20:28:55', '192.168.1.36', 'Mock Agent', 'fp_912', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-27 20:28:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 15:41:55', '192.168.1.83', 'Mock Agent', 'fp_824', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-11 15:41:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 06:56:55', '192.168.1.213', 'Mock Agent', 'fp_881', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-24 06:56:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 15:36:55', '192.168.1.49', 'Mock Agent', 'fp_727', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-09 15:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 16:43:55', '192.168.1.248', 'Mock Agent', 'fp_643', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 16:43:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 13:57:55', '192.168.1.135', 'Mock Agent', 'fp_569', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-07 13:57:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 14:02:55', '192.168.1.131', 'Mock Agent', 'fp_219', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-02 14:02:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 02:23:55', '192.168.1.92', 'Mock Agent', 'fp_659', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-10 02:23:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 10:06:55', '192.168.1.14', 'Mock Agent', 'fp_961', 'Computer', 'Edge', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-28 10:06:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 19:47:55', '192.168.1.30', 'Mock Agent', 'fp_362', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-05 19:47:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 14:31:55', '192.168.1.52', 'Mock Agent', 'fp_713', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-08 14:31:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 12:03:55', '192.168.1.203', 'Mock Agent', 'fp_970', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-29 12:03:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 00:38:55', '192.168.1.122', 'Mock Agent', 'fp_166', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-06 00:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-30 13:39:55', '192.168.1.226', 'Mock Agent', 'fp_524', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-30 13:39:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 01:25:55', '192.168.1.66', 'Mock Agent', 'fp_260', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-24 01:25:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-07 14:15:55', '192.168.1.136', 'Mock Agent', 'fp_743', 'Computer', 'Safari', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-07 14:15:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 15:52:55', '192.168.1.66', 'Mock Agent', 'fp_517', 'Computer', 'Safari', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-24 15:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 05:50:55', '192.168.1.126', 'Mock Agent', 'fp_899', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-01 05:50:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 03:21:55', '192.168.1.80', 'Mock Agent', 'fp_374', 'Computer', 'Safari', 'Linux', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-21 03:21:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-23 19:25:55', '192.168.1.92', 'Mock Agent', 'fp_765', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-23 19:25:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 23:42:55', '192.168.1.85', 'Mock Agent', 'fp_119', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-26 23:42:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 23:36:55', '192.168.1.179', 'Mock Agent', 'fp_505', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-08 23:36:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 13:28:55', '192.168.1.79', 'Mock Agent', 'fp_227', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-24 13:28:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 20:55:55', '192.168.1.115', 'Mock Agent', 'fp_161', 'Computer', 'Safari', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-11 20:55:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 09:14:55', '192.168.1.57', 'Mock Agent', 'fp_632', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-11 09:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 23:56:55', '192.168.1.16', 'Mock Agent', 'fp_786', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-21 23:56:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 07:30:55', '192.168.1.224', 'Mock Agent', 'fp_572', 'Computer', 'Edge', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-24 07:30:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-10 01:01:55', '192.168.1.87', 'Mock Agent', 'fp_961', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-10 01:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 14:20:55', '192.168.1.128', 'Mock Agent', 'fp_552', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-05-02 14:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 23:18:55', '192.168.1.30', 'Mock Agent', 'fp_252', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-12 23:18:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-20 06:50:55', '192.168.1.182', 'Mock Agent', 'fp_123', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-20 06:50:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-21 12:22:55', '192.168.1.191', 'Mock Agent', 'fp_822', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-21 12:22:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-11 20:57:55', '192.168.1.215', 'Mock Agent', 'fp_755', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-11 20:57:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 04:30:55', '192.168.1.84', 'Mock Agent', 'fp_482', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-27 04:30:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 21:40:55', '192.168.1.111', 'Mock Agent', 'fp_311', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-29 21:40:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 17:23:55', '192.168.1.150', 'Mock Agent', 'fp_712', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-25 17:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 06:23:55', '192.168.1.167', 'Mock Agent', 'fp_949', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-22 06:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 03:56:55', '192.168.1.186', 'Mock Agent', 'fp_900', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-30 03:56:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 21:42:55', '192.168.1.49', 'Mock Agent', 'fp_783', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-19 21:42:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 17:20:55', '192.168.1.33', 'Mock Agent', 'fp_187', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-26 17:20:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 04:33:55', '192.168.1.2', 'Mock Agent', 'fp_389', 'Computer', 'Edge', 'Linux', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-30 04:33:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-04 14:22:55', '192.168.1.110', 'Mock Agent', 'fp_610', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-04 14:22:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 06:54:55', '192.168.1.117', 'Mock Agent', 'fp_511', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-15 06:54:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 21:05:55', '192.168.1.197', 'Mock Agent', 'fp_768', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-01 21:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-25 14:54:55', '192.168.1.111', 'Mock Agent', 'fp_749', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-25 14:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 20:24:55', '192.168.1.37', 'Mock Agent', 'fp_986', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-05-04 20:24:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 11:53:55', '192.168.1.69', 'Mock Agent', 'fp_646', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-21 11:53:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-16 23:03:55', '192.168.1.229', 'Mock Agent', 'fp_492', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-16 23:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-18 07:44:55', '192.168.1.13', 'Mock Agent', 'fp_774', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-18 07:44:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-07 05:24:55', '192.168.1.239', 'Mock Agent', 'fp_466', 'Computer', 'Chrome', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-07 05:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 09:00:55', '192.168.1.34', 'Mock Agent', 'fp_783', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-03 09:00:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 09:05:55', '192.168.1.61', 'Mock Agent', 'fp_781', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-29 09:05:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 23:27:55', '192.168.1.191', 'Mock Agent', 'fp_768', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-29 23:27:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 02:42:55', '192.168.1.175', 'Mock Agent', 'fp_652', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 35, 0, 2, 'Login at unusual hours, 2 recent failed login attempts', '2026-04-07 02:42:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 19:19:55', '192.168.1.160', 'Mock Agent', 'fp_657', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-22 19:19:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 15:52:55', '192.168.1.203', 'Mock Agent', 'fp_342', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-05-03 15:52:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-19 09:25:55', '192.168.1.184', 'Mock Agent', 'fp_611', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-19 09:25:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 06:56:55', '192.168.1.218', 'Mock Agent', 'fp_254', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-14 06:56:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 21:11:55', '192.168.1.114', 'Mock Agent', 'fp_682', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-26 21:11:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 12:13:55', '192.168.1.244', 'Mock Agent', 'fp_933', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-14 12:13:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 07:09:55', '192.168.1.58', 'Mock Agent', 'fp_784', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-23 07:09:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 20:30:55', '192.168.1.55', 'Mock Agent', 'fp_499', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 20:30:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 09:33:55', '192.168.1.147', 'Mock Agent', 'fp_588', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-03 09:33:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 05:34:55', '192.168.1.57', 'Mock Agent', 'fp_987', 'Computer', 'Firefox', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-30 05:34:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 09:33:55', '192.168.1.104', 'Mock Agent', 'fp_755', 'Computer', 'Safari', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-23 09:33:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-18 07:29:55', '192.168.1.239', 'Mock Agent', 'fp_639', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-18 07:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 07:06:55', '192.168.1.236', 'Mock Agent', 'fp_688', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 07:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 18:08:55', '192.168.1.113', 'Mock Agent', 'fp_260', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-26 18:08:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 17:56:55', '192.168.1.91', 'Mock Agent', 'fp_728', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-21 17:56:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 22:07:55', '192.168.1.21', 'Mock Agent', 'fp_144', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-05-06 22:07:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-20 21:07:55', '192.168.1.100', 'Mock Agent', 'fp_469', 'Computer', 'Safari', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-20 21:07:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-15 07:19:55', '192.168.1.17', 'Mock Agent', 'fp_524', 'Computer', 'Firefox', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-15 07:19:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 13:29:55', '192.168.1.255', 'Mock Agent', 'fp_879', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-30 13:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 03:32:55', '192.168.1.61', 'Mock Agent', 'fp_348', 'Computer', 'Edge', 'Linux', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-04 03:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 19:13:55', '192.168.1.212', 'Mock Agent', 'fp_374', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-23 19:13:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 00:40:55', '192.168.1.127', 'Mock Agent', 'fp_979', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-27 00:40:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 15:43:55', '192.168.1.249', 'Mock Agent', 'fp_115', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 15:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 14:24:55', '192.168.1.74', 'Mock Agent', 'fp_727', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-06 14:24:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 10:32:55', '192.168.1.154', 'Mock Agent', 'fp_662', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 10:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 22:57:55', '192.168.1.245', 'Mock Agent', 'fp_211', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-24 22:57:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 14:39:55', '192.168.1.33', 'Mock Agent', 'fp_923', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-30 14:39:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 13:32:55', '192.168.1.188', 'Mock Agent', 'fp_137', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-05-06 13:32:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 18:41:55', '192.168.1.43', 'Mock Agent', 'fp_347', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-25 18:41:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 01:23:55', '192.168.1.139', 'Mock Agent', 'fp_451', 'Computer', 'Edge', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-28 01:23:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 18:21:55', '192.168.1.90', 'Mock Agent', 'fp_385', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 18:21:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 04:18:55', '192.168.1.249', 'Mock Agent', 'fp_940', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-05 04:18:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 15:05:55', '192.168.1.216', 'Mock Agent', 'fp_122', 'Computer', 'Safari', 'Android', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-23 15:05:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 02:32:55', '192.168.1.26', 'Mock Agent', 'fp_358', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-30 02:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-05 11:37:55', '192.168.1.33', 'Mock Agent', 'fp_829', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-05 11:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 08:52:55', '192.168.1.189', 'Mock Agent', 'fp_397', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-09 08:52:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 23:48:55', '192.168.1.75', 'Mock Agent', 'fp_522', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-26 23:48:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-03 18:09:55', '192.168.1.89', 'Mock Agent', 'fp_929', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 18:09:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-18 05:49:55', '192.168.1.68', 'Mock Agent', 'fp_550', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-18 05:49:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 23:32:55', '192.168.1.52', 'Mock Agent', 'fp_446', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-06 23:32:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 20:57:55', '192.168.1.87', 'Mock Agent', 'fp_519', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-14 20:57:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 03:30:55', '192.168.1.107', 'Mock Agent', 'fp_801', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-28 03:30:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 17:02:55', '192.168.1.127', 'Mock Agent', 'fp_646', 'Computer', 'Edge', 'Windows', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-28 17:02:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 02:36:55', '192.168.1.220', 'Mock Agent', 'fp_776', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-26 02:36:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 23:18:55', '192.168.1.85', 'Mock Agent', 'fp_313', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 23:18:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-26 23:50:55', '192.168.1.202', 'Mock Agent', 'fp_432', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-26 23:50:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 08:51:55', '192.168.1.10', 'Mock Agent', 'fp_544', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-03 08:51:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-20 19:50:55', '192.168.1.230', 'Mock Agent', 'fp_993', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-20 19:50:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 14:48:55', '192.168.1.224', 'Mock Agent', 'fp_504', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-21 14:48:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 11:32:55', '192.168.1.64', 'Mock Agent', 'fp_674', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 11:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 06:35:55', '192.168.1.78', 'Mock Agent', 'fp_822', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-05 06:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-22 01:29:55', '192.168.1.91', 'Mock Agent', 'fp_600', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-22 01:29:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 10:10:55', '192.168.1.222', 'Mock Agent', 'fp_883', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-28 10:10:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-11 00:29:55', '192.168.1.160', 'Mock Agent', 'fp_741', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-11 00:29:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 03:46:55', '192.168.1.255', 'Mock Agent', 'fp_126', 'Computer', 'Edge', 'Android', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-20 03:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-20 06:54:55', '192.168.1.19', 'Mock Agent', 'fp_416', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-20 06:54:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 06:03:55', '192.168.1.223', 'Mock Agent', 'fp_953', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-11 06:03:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 05:17:55', '192.168.1.160', 'Mock Agent', 'fp_959', 'Computer', 'Safari', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-11 05:17:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 10:16:55', '192.168.1.215', 'Mock Agent', 'fp_557', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 10:16:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 23:14:55', '192.168.1.41', 'Mock Agent', 'fp_485', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-03 23:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 20:14:55', '192.168.1.85', 'Mock Agent', 'fp_370', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 20:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 12:18:55', '192.168.1.16', 'Mock Agent', 'fp_861', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-19 12:18:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 05:32:55', '192.168.1.150', 'Mock Agent', 'fp_860', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 05:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 21:28:55', '192.168.1.235', 'Mock Agent', 'fp_685', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-28 21:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 22:07:55', '192.168.1.27', 'Mock Agent', 'fp_353', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-20 22:07:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 10:21:55', '192.168.1.249', 'Mock Agent', 'fp_866', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-16 10:21:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-10 06:12:55', '192.168.1.61', 'Mock Agent', 'fp_670', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-10 06:12:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 10:37:55', '192.168.1.163', 'Mock Agent', 'fp_316', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-30 10:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 21:20:55', '192.168.1.58', 'Mock Agent', 'fp_459', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 21:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 03:46:55', '192.168.1.31', 'Mock Agent', 'fp_876', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-28 03:46:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 22:06:55', '192.168.1.173', 'Mock Agent', 'fp_867', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-27 22:06:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-11 16:56:55', '192.168.1.98', 'Mock Agent', 'fp_949', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-11 16:56:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 20:14:55', '192.168.1.253', 'Mock Agent', 'fp_578', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-30 20:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 06:18:55', '192.168.1.111', 'Mock Agent', 'fp_288', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-29 06:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 20:20:55', '192.168.1.56', 'Mock Agent', 'fp_953', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-30 20:20:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 01:33:55', '192.168.1.98', 'Mock Agent', 'fp_287', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-08 01:33:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 15:38:55', '192.168.1.240', 'Mock Agent', 'fp_857', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-06 15:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 14:15:55', '192.168.1.145', 'Mock Agent', 'fp_781', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-18 14:15:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 11:23:55', '192.168.1.74', 'Mock Agent', 'fp_813', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-23 11:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 14:11:55', '192.168.1.254', 'Mock Agent', 'fp_122', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-26 14:11:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 18:59:55', '192.168.1.189', 'Mock Agent', 'fp_860', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-22 18:59:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 02:29:55', '192.168.1.27', 'Mock Agent', 'fp_304', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-12 02:29:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 00:27:55', '192.168.1.93', 'Mock Agent', 'fp_425', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-17 00:27:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-23 12:39:55', '192.168.1.134', 'Mock Agent', 'fp_310', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-23 12:39:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 14:36:55', '192.168.1.228', 'Mock Agent', 'fp_309', 'Computer', 'Edge', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-11 14:36:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-26 19:15:55', '192.168.1.203', 'Mock Agent', 'fp_644', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 19:15:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 00:14:55', '192.168.1.126', 'Mock Agent', 'fp_627', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-19 00:14:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 09:25:55', '192.168.1.10', 'Mock Agent', 'fp_563', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 09:25:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 09:21:55', '192.168.1.188', 'Mock Agent', 'fp_228', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 09:21:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-04 16:20:55', '192.168.1.248', 'Mock Agent', 'fp_901', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-04 16:20:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 02:54:55', '192.168.1.112', 'Mock Agent', 'fp_689', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-24 02:54:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 17:03:55', '192.168.1.55', 'Mock Agent', 'fp_949', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-12 17:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-29 03:04:55', '192.168.1.218', 'Mock Agent', 'fp_908', 'Computer', 'Firefox', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-29 03:04:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 00:33:55', '192.168.1.51', 'Mock Agent', 'fp_769', 'Computer', 'Edge', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-12 00:33:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-06 07:19:55', '192.168.1.209', 'Mock Agent', 'fp_684', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-06 07:19:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 20:16:55', '192.168.1.60', 'Mock Agent', 'fp_689', 'Computer', 'Edge', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-15 20:16:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 02:00:55', '192.168.1.143', 'Mock Agent', 'fp_818', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-09 02:00:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 02:59:55', '192.168.1.174', 'Mock Agent', 'fp_429', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 35, 0, 2, 'Login at unusual hours, 2 recent failed login attempts', '2026-04-07 02:59:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 01:10:55', '192.168.1.249', 'Mock Agent', 'fp_630', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-26 01:10:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 17:19:55', '192.168.1.170', 'Mock Agent', 'fp_711', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-09 17:19:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 14:21:55', '192.168.1.19', 'Mock Agent', 'fp_440', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 14:21:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 13:23:55', '192.168.1.121', 'Mock Agent', 'fp_607', 'Computer', 'Safari', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-15 13:23:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 00:10:55', '192.168.1.25', 'Mock Agent', 'fp_724', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-05-01 00:10:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 20:01:55', '192.168.1.166', 'Mock Agent', 'fp_454', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-13 20:01:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-20 13:03:55', '192.168.1.133', 'Mock Agent', 'fp_172', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-20 13:03:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 01:44:55', '192.168.1.37', 'Mock Agent', 'fp_356', 'Computer', 'Safari', 'Linux', 'BLOCKED', 85, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts', '2026-05-06 01:44:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 10:55:55', '192.168.1.223', 'Mock Agent', 'fp_432', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-15 10:55:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 23:03:55', '192.168.1.232', 'Mock Agent', 'fp_919', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-19 23:03:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-21 05:10:55', '192.168.1.12', 'Mock Agent', 'fp_130', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-21 05:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 19:36:55', '192.168.1.28', 'Mock Agent', 'fp_788', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-01 19:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 19:07:55', '192.168.1.76', 'Mock Agent', 'fp_763', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 19:07:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 16:28:55', '192.168.1.164', 'Mock Agent', 'fp_465', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 16:28:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 14:44:55', '192.168.1.208', 'Mock Agent', 'fp_419', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-28 14:44:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-18 02:15:55', '192.168.1.76', 'Mock Agent', 'fp_296', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-18 02:15:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 18:36:55', '192.168.1.164', 'Mock Agent', 'fp_907', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-09 18:36:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-23 04:53:55', '192.168.1.127', 'Mock Agent', 'fp_573', 'Computer', 'Firefox', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-23 04:53:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 15:07:55', '192.168.1.220', 'Mock Agent', 'fp_930', 'Computer', 'Safari', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-26 15:07:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 06:32:55', '192.168.1.103', 'Mock Agent', 'fp_319', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-06 06:32:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 01:01:55', '192.168.1.174', 'Mock Agent', 'fp_892', 'Computer', 'Edge', 'Windows', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-05-03 01:01:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 23:01:55', '192.168.1.97', 'Mock Agent', 'fp_374', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-05-03 23:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 00:46:55', '192.168.1.100', 'Mock Agent', 'fp_641', 'Computer', 'Chrome', 'MacOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-13 00:46:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 05:07:55', '192.168.1.206', 'Mock Agent', 'fp_342', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-18 05:07:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 07:14:55', '192.168.1.196', 'Mock Agent', 'fp_901', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-07 07:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-27 06:04:55', '192.168.1.204', 'Mock Agent', 'fp_209', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-27 06:04:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-18 14:05:55', '192.168.1.168', 'Mock Agent', 'fp_661', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-18 14:05:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 22:13:55', '192.168.1.174', 'Mock Agent', 'fp_735', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-17 22:13:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 17:14:55', '192.168.1.93', 'Mock Agent', 'fp_728', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-17 17:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 00:45:55', '192.168.1.62', 'Mock Agent', 'fp_474', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-17 00:45:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 00:37:55', '192.168.1.190', 'Mock Agent', 'fp_151', 'Computer', 'Edge', 'iOS', 'BLOCKED', 95, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-05-01 00:37:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 03:01:55', '192.168.1.178', 'Mock Agent', 'fp_744', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-30 03:01:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 07:54:55', '192.168.1.253', 'Mock Agent', 'fp_589', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-24 07:54:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-17 14:02:55', '192.168.1.107', 'Mock Agent', 'fp_288', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-17 14:02:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 16:43:55', '192.168.1.50', 'Mock Agent', 'fp_668', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 16:43:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 10:20:55', '192.168.1.182', 'Mock Agent', 'fp_488', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-30 10:20:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 06:34:55', '192.168.1.72', 'Mock Agent', 'fp_357', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-28 06:34:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 17:17:55', '192.168.1.23', 'Mock Agent', 'fp_886', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-14 17:17:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 04:33:55', '192.168.1.4', 'Mock Agent', 'fp_490', 'Computer', 'Safari', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-05-04 04:33:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 04:01:55', '192.168.1.107', 'Mock Agent', 'fp_323', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-28 04:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 18:37:55', '192.168.1.36', 'Mock Agent', 'fp_386', 'Computer', 'Safari', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-12 18:37:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-20 14:06:55', '192.168.1.246', 'Mock Agent', 'fp_565', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-20 14:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 23:51:55', '192.168.1.83', 'Mock Agent', 'fp_646', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-03 23:51:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 11:24:55', '192.168.1.127', 'Mock Agent', 'fp_148', 'Computer', 'Chrome', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-02 11:24:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 19:09:55', '192.168.1.14', 'Mock Agent', 'fp_617', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-27 19:09:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-16 07:42:55', '192.168.1.190', 'Mock Agent', 'fp_948', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-16 07:42:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 07:03:55', '192.168.1.83', 'Mock Agent', 'fp_887', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-15 07:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 18:01:55', '192.168.1.178', 'Mock Agent', 'fp_137', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-09 18:01:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 10:45:55', '192.168.1.231', 'Mock Agent', 'fp_890', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-12 10:45:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 17:59:55', '192.168.1.18', 'Mock Agent', 'fp_766', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-09 17:59:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 19:40:55', '192.168.1.114', 'Mock Agent', 'fp_339', 'Computer', 'Safari', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-21 19:40:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 09:21:55', '192.168.1.227', 'Mock Agent', 'fp_665', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-14 09:21:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 08:15:55', '192.168.1.98', 'Mock Agent', 'fp_554', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-06 08:15:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-05 10:35:55', '192.168.1.219', 'Mock Agent', 'fp_835', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-05 10:35:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-04 06:33:55', '192.168.1.175', 'Mock Agent', 'fp_755', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-04 06:33:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 15:28:55', '192.168.1.95', 'Mock Agent', 'fp_944', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 15:28:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-23 05:14:55', '192.168.1.72', 'Mock Agent', 'fp_722', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-23 05:14:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 06:55:55', '192.168.1.33', 'Mock Agent', 'fp_844', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 06:55:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 22:40:55', '192.168.1.133', 'Mock Agent', 'fp_549', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-06 22:40:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 21:07:55', '192.168.1.106', 'Mock Agent', 'fp_415', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-28 21:07:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-10 21:28:55', '192.168.1.73', 'Mock Agent', 'fp_142', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-10 21:28:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 01:19:55', '192.168.1.41', 'Mock Agent', 'fp_737', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-30 01:19:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 11:00:55', '192.168.1.156', 'Mock Agent', 'fp_161', 'Computer', 'Edge', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-10 11:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 04:14:55', '192.168.1.103', 'Mock Agent', 'fp_931', 'Computer', 'Safari', 'Windows', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-06 04:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-13 13:28:55', '192.168.1.28', 'Mock Agent', 'fp_367', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 13:28:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 12:13:55', '192.168.1.117', 'Mock Agent', 'fp_484', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-14 12:13:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 00:22:55', '192.168.1.92', 'Mock Agent', 'fp_858', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-27 00:22:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-28 23:23:55', '192.168.1.85', 'Mock Agent', 'fp_275', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-28 23:23:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 14:43:55', '192.168.1.69', 'Mock Agent', 'fp_846', 'Computer', 'Safari', 'Android', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-27 14:43:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 15:18:55', '192.168.1.89', 'Mock Agent', 'fp_802', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-08 15:18:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 15:53:55', '192.168.1.197', 'Mock Agent', 'fp_128', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 15:53:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 23:17:55', '192.168.1.125', 'Mock Agent', 'fp_319', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-05 23:17:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-20 15:23:55', '192.168.1.80', 'Mock Agent', 'fp_454', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-20 15:23:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 00:14:55', '192.168.1.178', 'Mock Agent', 'fp_965', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 35, 0, 2, 'Login at unusual hours, 2 recent failed login attempts', '2026-04-08 00:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 15:43:55', '192.168.1.163', 'Mock Agent', 'fp_282', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-20 15:43:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-16 05:17:55', '192.168.1.213', 'Mock Agent', 'fp_251', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-16 05:17:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 19:08:55', '192.168.1.81', 'Mock Agent', 'fp_790', 'Computer', 'Edge', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-14 19:08:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-06 13:56:55', '192.168.1.217', 'Mock Agent', 'fp_479', 'Computer', 'Safari', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-06 13:56:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 08:33:55', '192.168.1.185', 'Mock Agent', 'fp_592', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 08:33:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-20 19:00:55', '192.168.1.4', 'Mock Agent', 'fp_618', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-20 19:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-28 08:53:55', '192.168.1.180', 'Mock Agent', 'fp_277', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-28 08:53:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 10:47:55', '192.168.1.205', 'Mock Agent', 'fp_727', 'Computer', 'Safari', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-06 10:47:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 14:27:55', '192.168.1.90', 'Mock Agent', 'fp_819', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-05-03 14:27:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 18:37:55', '192.168.1.30', 'Mock Agent', 'fp_571', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 18:37:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 05:11:55', '192.168.1.196', 'Mock Agent', 'fp_845', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 05:11:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 15:16:55', '192.168.1.177', 'Mock Agent', 'fp_646', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-22 15:16:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 10:05:55', '192.168.1.28', 'Mock Agent', 'fp_807', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-05-03 10:05:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 15:59:55', '192.168.1.176', 'Mock Agent', 'fp_859', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 15:59:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 01:03:55', '192.168.1.211', 'Mock Agent', 'fp_618', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-10 01:03:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 01:47:55', '192.168.1.22', 'Mock Agent', 'fp_409', 'Computer', 'Firefox', 'Android', 'BLOCKED', 85, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts', '2026-04-17 01:47:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 13:38:55', '192.168.1.190', 'Mock Agent', 'fp_336', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-02 13:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 15:32:55', '192.168.1.183', 'Mock Agent', 'fp_258', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-27 15:32:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 13:55:55', '192.168.1.24', 'Mock Agent', 'fp_141', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-29 13:55:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-23 23:59:55', '192.168.1.77', 'Mock Agent', 'fp_146', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-23 23:59:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-07 03:11:55', '192.168.1.118', 'Mock Agent', 'fp_504', 'Computer', 'Edge', 'Windows', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-07 03:11:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 09:48:55', '192.168.1.51', 'Mock Agent', 'fp_758', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-05-03 09:48:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 15:02:55', '192.168.1.3', 'Mock Agent', 'fp_163', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-28 15:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 23:37:55', '192.168.1.16', 'Mock Agent', 'fp_844', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-29 23:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-30 02:14:55', '192.168.1.70', 'Mock Agent', 'fp_357', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 35, 0, 1, 'Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-30 02:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 14:06:55', '192.168.1.40', 'Mock Agent', 'fp_809', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-22 14:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 00:57:55', '192.168.1.113', 'Mock Agent', 'fp_447', 'Computer', 'Edge', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-15 00:57:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-04 16:21:55', '192.168.1.33', 'Mock Agent', 'fp_192', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 16:21:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-07 13:11:55', '192.168.1.96', 'Mock Agent', 'fp_719', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-07 13:11:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 01:34:55', '192.168.1.249', 'Mock Agent', 'fp_368', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-25 01:34:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 23:23:55', '192.168.1.150', 'Mock Agent', 'fp_100', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-22 23:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 13:47:55', '192.168.1.43', 'Mock Agent', 'fp_373', 'Computer', 'Edge', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-12 13:47:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 10:49:55', '192.168.1.92', 'Mock Agent', 'fp_570', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-09 10:49:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-11 01:50:55', '192.168.1.31', 'Mock Agent', 'fp_278', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-11 01:50:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 11:01:55', '192.168.1.47', 'Mock Agent', 'fp_948', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-19 11:01:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 07:41:55', '192.168.1.255', 'Mock Agent', 'fp_615', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-12 07:41:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-18 08:47:55', '192.168.1.156', 'Mock Agent', 'fp_977', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-18 08:47:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 20:29:55', '192.168.1.89', 'Mock Agent', 'fp_629', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-30 20:29:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 11:32:55', '192.168.1.125', 'Mock Agent', 'fp_187', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-27 11:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 00:03:55', '192.168.1.148', 'Mock Agent', 'fp_111', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-20 00:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 15:42:55', '192.168.1.4', 'Mock Agent', 'fp_315', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-09 15:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 21:52:55', '192.168.1.53', 'Mock Agent', 'fp_769', 'Computer', 'Edge', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-01 21:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 17:42:55', '192.168.1.135', 'Mock Agent', 'fp_959', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-16 17:42:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 06:35:55', '192.168.1.190', 'Mock Agent', 'fp_380', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 06:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 07:35:55', '192.168.1.91', 'Mock Agent', 'fp_797', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-03 07:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 17:46:55', '192.168.1.230', 'Mock Agent', 'fp_824', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-13 17:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 16:14:55', '192.168.1.174', 'Mock Agent', 'fp_762', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-09 16:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-26 23:32:55', '192.168.1.180', 'Mock Agent', 'fp_758', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-26 23:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-17 04:56:55', '192.168.1.167', 'Mock Agent', 'fp_306', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-17 04:56:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 00:54:55', '192.168.1.117', 'Mock Agent', 'fp_254', 'Computer', 'Safari', 'Windows', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-05-02 00:54:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 17:20:55', '192.168.1.111', 'Mock Agent', 'fp_135', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-08 17:20:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-16 19:40:55', '192.168.1.64', 'Mock Agent', 'fp_774', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-16 19:40:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 12:29:55', '192.168.1.241', 'Mock Agent', 'fp_244', 'Computer', 'Safari', 'Linux', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-14 12:29:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 19:32:55', '192.168.1.170', 'Mock Agent', 'fp_353', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-16 19:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 09:27:55', '192.168.1.245', 'Mock Agent', 'fp_904', 'Computer', 'Edge', 'Windows', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-18 09:27:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 20:48:55', '192.168.1.80', 'Mock Agent', 'fp_288', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 20:48:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 21:27:55', '192.168.1.150', 'Mock Agent', 'fp_821', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-06 21:27:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 01:49:55', '192.168.1.237', 'Mock Agent', 'fp_217', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-15 01:49:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 01:23:55', '192.168.1.212', 'Mock Agent', 'fp_318', 'Computer', 'Edge', 'Windows', 'BLOCKED', 85, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts', '2026-05-03 01:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 12:59:55', '192.168.1.205', 'Mock Agent', 'fp_907', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-06 12:59:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 02:39:55', '192.168.1.172', 'Mock Agent', 'fp_149', 'Computer', 'Firefox', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-03 02:39:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-13 23:43:55', '192.168.1.215', 'Mock Agent', 'fp_248', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-13 23:43:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 13:28:55', '192.168.1.96', 'Mock Agent', 'fp_812', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-08 13:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 08:35:55', '192.168.1.216', 'Mock Agent', 'fp_847', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-07 08:35:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 11:06:55', '192.168.1.24', 'Mock Agent', 'fp_338', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 11:06:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 17:59:55', '192.168.1.223', 'Mock Agent', 'fp_719', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-07 17:59:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-08 11:24:55', '192.168.1.221', 'Mock Agent', 'fp_319', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-08 11:24:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 06:48:55', '192.168.1.135', 'Mock Agent', 'fp_585', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 06:48:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 04:04:55', '192.168.1.185', 'Mock Agent', 'fp_598', 'Computer', 'Chrome', 'Android', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-03 04:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 23:50:55', '192.168.1.154', 'Mock Agent', 'fp_264', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 23:50:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 21:29:55', '192.168.1.247', 'Mock Agent', 'fp_362', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-02 21:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 20:18:55', '192.168.1.223', 'Mock Agent', 'fp_482', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-29 20:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 16:18:55', '192.168.1.147', 'Mock Agent', 'fp_680', 'Computer', 'Safari', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-06 16:18:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 02:35:55', '192.168.1.247', 'Mock Agent', 'fp_520', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-25 02:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 01:05:55', '192.168.1.254', 'Mock Agent', 'fp_690', 'Computer', 'Firefox', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-30 01:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 18:16:55', '192.168.1.54', 'Mock Agent', 'fp_264', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-30 18:16:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 00:17:55', '192.168.1.41', 'Mock Agent', 'fp_299', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-30 00:17:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-25 07:45:55', '192.168.1.63', 'Mock Agent', 'fp_480', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-25 07:45:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 05:24:55', '192.168.1.156', 'Mock Agent', 'fp_786', 'Computer', 'Chrome', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-19 05:24:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 03:29:55', '192.168.1.64', 'Mock Agent', 'fp_252', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-26 03:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-08 19:33:55', '192.168.1.24', 'Mock Agent', 'fp_696', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-08 19:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 12:25:55', '192.168.1.5', 'Mock Agent', 'fp_981', 'Computer', 'Firefox', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-17 12:25:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-13 21:54:55', '192.168.1.178', 'Mock Agent', 'fp_328', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-13 21:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-29 11:00:55', '192.168.1.23', 'Mock Agent', 'fp_506', 'Computer', 'Edge', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 11:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 14:40:55', '192.168.1.161', 'Mock Agent', 'fp_538', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-05 14:40:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-23 11:49:55', '192.168.1.76', 'Mock Agent', 'fp_816', 'Computer', 'Edge', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-23 11:49:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-10 17:31:55', '192.168.1.191', 'Mock Agent', 'fp_487', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-10 17:31:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 18:34:55', '192.168.1.123', 'Mock Agent', 'fp_874', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-27 18:34:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 06:21:55', '192.168.1.14', 'Mock Agent', 'fp_563', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-28 06:21:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 14:31:55', '192.168.1.119', 'Mock Agent', 'fp_154', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-03 14:31:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 07:25:55', '192.168.1.14', 'Mock Agent', 'fp_540', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-12 07:25:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 15:51:55', '192.168.1.187', 'Mock Agent', 'fp_707', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-14 15:51:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 20:22:55', '192.168.1.58', 'Mock Agent', 'fp_833', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-15 20:22:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 20:42:55', '192.168.1.5', 'Mock Agent', 'fp_412', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-17 20:42:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-04 21:48:55', '192.168.1.204', 'Mock Agent', 'fp_718', 'Computer', 'Safari', 'iOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-04 21:48:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 12:29:55', '192.168.1.216', 'Mock Agent', 'fp_840', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-25 12:29:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 09:58:55', '192.168.1.168', 'Mock Agent', 'fp_140', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 09:58:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 15:18:55', '192.168.1.236', 'Mock Agent', 'fp_251', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-14 15:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 10:13:55', '192.168.1.251', 'Mock Agent', 'fp_446', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-18 10:13:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 21:12:55', '192.168.1.144', 'Mock Agent', 'fp_618', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-06 21:12:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 21:13:55', '192.168.1.77', 'Mock Agent', 'fp_846', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-05 21:13:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 21:04:55', '192.168.1.21', 'Mock Agent', 'fp_159', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-15 21:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 13:04:55', '192.168.1.146', 'Mock Agent', 'fp_379', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-30 13:04:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 06:09:55', '192.168.1.165', 'Mock Agent', 'fp_998', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-24 06:09:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-12 07:21:55', '192.168.1.161', 'Mock Agent', 'fp_864', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-12 07:21:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 09:26:55', '192.168.1.54', 'Mock Agent', 'fp_913', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 09:26:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 08:23:55', '192.168.1.202', 'Mock Agent', 'fp_575', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 08:23:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 04:07:55', '192.168.1.143', 'Mock Agent', 'fp_829', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-14 04:07:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 13:50:55', '192.168.1.87', 'Mock Agent', 'fp_708', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-17 13:50:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 16:39:55', '192.168.1.34', 'Mock Agent', 'fp_582', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-27 16:39:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 03:11:55', '192.168.1.76', 'Mock Agent', 'fp_599', 'Computer', 'Chrome', 'Linux', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-23 03:11:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 15:06:55', '192.168.1.172', 'Mock Agent', 'fp_510', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 15:06:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-24 10:10:55', '192.168.1.160', 'Mock Agent', 'fp_442', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 10:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-12 07:36:55', '192.168.1.132', 'Mock Agent', 'fp_354', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-12 07:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 22:57:55', '192.168.1.184', 'Mock Agent', 'fp_837', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-06 22:57:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-28 09:19:55', '192.168.1.191', 'Mock Agent', 'fp_734', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-28 09:19:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-23 12:22:55', '192.168.1.66', 'Mock Agent', 'fp_244', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-23 12:22:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 01:45:55', '192.168.1.108', 'Mock Agent', 'fp_609', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-08 01:45:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 09:31:55', '192.168.1.52', 'Mock Agent', 'fp_616', 'Computer', 'Safari', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-25 09:31:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 09:21:55', '192.168.1.116', 'Mock Agent', 'fp_945', 'Computer', 'Safari', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-09 09:21:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 11:28:55', '192.168.1.64', 'Mock Agent', 'fp_769', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-27 11:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 09:32:55', '192.168.1.143', 'Mock Agent', 'fp_310', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-05-02 09:32:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 08:14:55', '192.168.1.255', 'Mock Agent', 'fp_602', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-15 08:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 18:47:55', '192.168.1.33', 'Mock Agent', 'fp_637', 'Computer', 'Safari', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-09 18:47:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 12:42:55', '192.168.1.29', 'Mock Agent', 'fp_510', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-17 12:42:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 21:20:55', '192.168.1.236', 'Mock Agent', 'fp_104', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-02 21:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 17:16:55', '192.168.1.248', 'Mock Agent', 'fp_163', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-22 17:16:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-20 11:55:55', '192.168.1.117', 'Mock Agent', 'fp_949', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-20 11:55:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 18:28:55', '192.168.1.183', 'Mock Agent', 'fp_308', 'Computer', 'Edge', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-28 18:28:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 14:00:55', '192.168.1.95', 'Mock Agent', 'fp_927', 'Computer', 'Safari', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-21 14:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-25 02:13:55', '192.168.1.183', 'Mock Agent', 'fp_794', 'Computer', 'Edge', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-25 02:13:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 06:32:55', '192.168.1.216', 'Mock Agent', 'fp_970', 'Computer', 'Edge', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 06:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-16 22:28:55', '192.168.1.59', 'Mock Agent', 'fp_489', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-16 22:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 12:54:55', '192.168.1.110', 'Mock Agent', 'fp_892', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 12:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 21:35:55', '192.168.1.32', 'Mock Agent', 'fp_179', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-21 21:35:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 12:21:55', '192.168.1.80', 'Mock Agent', 'fp_973', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-21 12:21:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-22 22:25:55', '192.168.1.181', 'Mock Agent', 'fp_237', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-22 22:25:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 19:46:55', '192.168.1.55', 'Mock Agent', 'fp_115', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-08 19:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 09:48:55', '192.168.1.62', 'Mock Agent', 'fp_246', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-11 09:48:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 12:17:55', '192.168.1.51', 'Mock Agent', 'fp_242', 'Computer', 'Edge', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 12:17:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-25 17:26:55', '192.168.1.89', 'Mock Agent', 'fp_266', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-25 17:26:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 21:44:55', '192.168.1.28', 'Mock Agent', 'fp_643', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-06 21:44:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-30 10:05:55', '192.168.1.158', 'Mock Agent', 'fp_980', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-30 10:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 14:54:55', '192.168.1.61', 'Mock Agent', 'fp_686', 'Computer', 'Safari', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-22 14:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 14:04:55', '192.168.1.116', 'Mock Agent', 'fp_583', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-08 14:04:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 12:58:55', '192.168.1.233', 'Mock Agent', 'fp_375', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-12 12:58:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 06:26:55', '192.168.1.176', 'Mock Agent', 'fp_256', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-08 06:26:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 05:42:55', '192.168.1.58', 'Mock Agent', 'fp_429', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-26 05:42:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 00:10:55', '192.168.1.93', 'Mock Agent', 'fp_498', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-05 00:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-11 12:13:55', '192.168.1.170', 'Mock Agent', 'fp_897', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-11 12:13:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 07:49:55', '192.168.1.33', 'Mock Agent', 'fp_806', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-17 07:49:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 17:19:55', '192.168.1.66', 'Mock Agent', 'fp_661', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-08 17:19:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 11:40:55', '192.168.1.151', 'Mock Agent', 'fp_744', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-29 11:40:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 09:33:55', '192.168.1.226', 'Mock Agent', 'fp_861', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-02 09:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-12 11:54:55', '192.168.1.214', 'Mock Agent', 'fp_598', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-12 11:54:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-07 05:50:55', '192.168.1.62', 'Mock Agent', 'fp_397', 'Computer', 'Safari', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-07 05:50:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 11:16:55', '192.168.1.239', 'Mock Agent', 'fp_694', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-20 11:16:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 06:31:55', '192.168.1.237', 'Mock Agent', 'fp_947', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-08 06:31:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 20:24:55', '192.168.1.198', 'Mock Agent', 'fp_128', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 20:24:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-08 17:42:55', '192.168.1.240', 'Mock Agent', 'fp_427', 'Computer', 'Edge', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-08 17:42:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 04:14:55', '192.168.1.237', 'Mock Agent', 'fp_412', 'Computer', 'Edge', 'Android', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-26 04:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 20:17:55', '192.168.1.29', 'Mock Agent', 'fp_291', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 20:17:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 09:01:55', '192.168.1.120', 'Mock Agent', 'fp_187', 'Computer', 'Edge', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-05-06 09:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 13:06:55', '192.168.1.84', 'Mock Agent', 'fp_294', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 13:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 08:13:55', '192.168.1.31', 'Mock Agent', 'fp_768', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-06 08:13:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 14:04:55', '192.168.1.217', 'Mock Agent', 'fp_472', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 14:04:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-04 03:44:55', '192.168.1.83', 'Mock Agent', 'fp_632', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-05-04 03:44:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 15:32:55', '192.168.1.237', 'Mock Agent', 'fp_867', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-29 15:32:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-04 19:51:55', '192.168.1.140', 'Mock Agent', 'fp_698', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-04 19:51:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 04:26:55', '192.168.1.238', 'Mock Agent', 'fp_821', 'Computer', 'Edge', 'Windows', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-13 04:26:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 10:27:55', '192.168.1.59', 'Mock Agent', 'fp_700', 'Computer', 'Chrome', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-29 10:27:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 20:02:55', '192.168.1.1', 'Mock Agent', 'fp_337', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-09 20:02:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-08 19:38:55', '192.168.1.72', 'Mock Agent', 'fp_340', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-08 19:38:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 05:09:55', '192.168.1.22', 'Mock Agent', 'fp_125', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-29 05:09:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 21:20:55', '192.168.1.173', 'Mock Agent', 'fp_223', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 21:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 06:07:55', '192.168.1.12', 'Mock Agent', 'fp_965', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-01 06:07:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-09 07:38:55', '192.168.1.207', 'Mock Agent', 'fp_266', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-09 07:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 23:45:55', '192.168.1.176', 'Mock Agent', 'fp_147', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-11 23:45:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 16:23:55', '192.168.1.213', 'Mock Agent', 'fp_483', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-02 16:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-28 08:37:55', '192.168.1.241', 'Mock Agent', 'fp_828', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-28 08:37:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 06:04:55', '192.168.1.231', 'Mock Agent', 'fp_305', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 06:04:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 08:34:55', '192.168.1.94', 'Mock Agent', 'fp_814', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-17 08:34:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 19:47:55', '192.168.1.204', 'Mock Agent', 'fp_633', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-25 19:47:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 10:40:55', '192.168.1.97', 'Mock Agent', 'fp_906', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 10:40:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 05:04:55', '192.168.1.148', 'Mock Agent', 'fp_431', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-19 05:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 19:08:55', '192.168.1.92', 'Mock Agent', 'fp_323', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 19:08:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 02:50:55', '192.168.1.194', 'Mock Agent', 'fp_889', 'Computer', 'Chrome', 'Android', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-05-01 02:50:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-25 18:56:55', '192.168.1.55', 'Mock Agent', 'fp_779', 'Computer', 'Edge', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-25 18:56:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 08:14:55', '192.168.1.142', 'Mock Agent', 'fp_699', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-05-04 08:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 01:52:55', '192.168.1.73', 'Mock Agent', 'fp_432', 'Computer', 'Edge', 'iOS', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-15 01:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-13 07:43:55', '192.168.1.240', 'Mock Agent', 'fp_795', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-13 07:43:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 06:20:55', '192.168.1.203', 'Mock Agent', 'fp_443', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-20 06:20:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 07:27:55', '192.168.1.181', 'Mock Agent', 'fp_348', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 07:27:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 02:07:55', '192.168.1.30', 'Mock Agent', 'fp_359', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-20 02:07:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 18:57:55', '192.168.1.130', 'Mock Agent', 'fp_643', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-24 18:57:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-12 10:22:55', '192.168.1.235', 'Mock Agent', 'fp_843', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-12 10:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 03:18:55', '192.168.1.139', 'Mock Agent', 'fp_937', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-25 03:18:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 19:45:55', '192.168.1.250', 'Mock Agent', 'fp_469', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 19:45:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-01 19:07:55', '192.168.1.28', 'Mock Agent', 'fp_733', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 19:07:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-24 03:50:55', '192.168.1.51', 'Mock Agent', 'fp_722', 'Computer', 'Safari', 'iOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-24 03:50:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-27 08:07:55', '192.168.1.168', 'Mock Agent', 'fp_154', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-27 08:07:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 12:19:55', '192.168.1.92', 'Mock Agent', 'fp_444', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 12:19:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-27 09:40:55', '192.168.1.56', 'Mock Agent', 'fp_120', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-27 09:40:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-27 08:03:55', '192.168.1.11', 'Mock Agent', 'fp_481', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-27 08:03:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 04:29:55', '192.168.1.229', 'Mock Agent', 'fp_356', 'Computer', 'Chrome', 'Android', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-13 04:29:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 00:10:55', '192.168.1.238', 'Mock Agent', 'fp_479', 'Computer', 'Edge', 'Linux', 'BLOCKED', 95, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 00:10:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 14:52:55', '192.168.1.248', 'Mock Agent', 'fp_657', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-30 14:52:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 07:15:55', '192.168.1.229', 'Mock Agent', 'fp_729', 'Computer', 'Edge', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-06 07:15:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 21:49:55', '192.168.1.148', 'Mock Agent', 'fp_584', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-29 21:49:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 16:04:55', '192.168.1.130', 'Mock Agent', 'fp_508', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 16:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 11:27:55', '192.168.1.62', 'Mock Agent', 'fp_355', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 11:27:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 15:03:55', '192.168.1.82', 'Mock Agent', 'fp_381', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 15:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-10 13:13:55', '192.168.1.227', 'Mock Agent', 'fp_827', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-10 13:13:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 01:36:55', '192.168.1.111', 'Mock Agent', 'fp_620', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-30 01:36:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 22:49:55', '192.168.1.199', 'Mock Agent', 'fp_763', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-10 22:49:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 23:46:55', '192.168.1.108', 'Mock Agent', 'fp_446', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-19 23:46:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-10 10:32:55', '192.168.1.169', 'Mock Agent', 'fp_565', 'Computer', 'Firefox', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-10 10:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-20 09:46:55', '192.168.1.195', 'Mock Agent', 'fp_407', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-20 09:46:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 15:15:55', '192.168.1.103', 'Mock Agent', 'fp_373', 'Computer', 'Firefox', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-28 15:15:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 21:24:55', '192.168.1.242', 'Mock Agent', 'fp_208', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-21 21:24:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-13 11:21:55', '192.168.1.115', 'Mock Agent', 'fp_110', 'Computer', 'Safari', 'Linux', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-13 11:21:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 19:42:55', '192.168.1.151', 'Mock Agent', 'fp_809', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-14 19:42:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 15:51:55', '192.168.1.117', 'Mock Agent', 'fp_254', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-21 15:51:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-14 16:35:55', '192.168.1.169', 'Mock Agent', 'fp_678', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-14 16:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 18:22:55', '192.168.1.149', 'Mock Agent', 'fp_681', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-01 18:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 19:51:55', '192.168.1.190', 'Mock Agent', 'fp_669', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-13 19:51:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 18:06:55', '192.168.1.148', 'Mock Agent', 'fp_910', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-13 18:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 10:29:55', '192.168.1.153', 'Mock Agent', 'fp_288', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-06 10:29:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 06:53:55', '192.168.1.39', 'Mock Agent', 'fp_351', 'Computer', 'Edge', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 06:53:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 03:24:55', '192.168.1.67', 'Mock Agent', 'fp_156', 'Computer', 'Safari', 'Linux', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-03 03:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 12:16:55', '192.168.1.165', 'Mock Agent', 'fp_408', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 12:16:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-12 11:47:55', '192.168.1.128', 'Mock Agent', 'fp_384', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-12 11:47:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 13:56:55', '192.168.1.106', 'Mock Agent', 'fp_838', 'Computer', 'Safari', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-02 13:56:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 21:23:55', '192.168.1.202', 'Mock Agent', 'fp_794', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-27 21:23:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 16:34:55', '192.168.1.205', 'Mock Agent', 'fp_281', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-05 16:34:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 16:57:55', '192.168.1.82', 'Mock Agent', 'fp_718', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-23 16:57:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 04:42:55', '192.168.1.8', 'Mock Agent', 'fp_192', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-17 04:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 17:37:55', '192.168.1.106', 'Mock Agent', 'fp_601', 'Computer', 'Edge', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 17:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 05:58:55', '192.168.1.101', 'Mock Agent', 'fp_415', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-14 05:58:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 04:53:55', '192.168.1.172', 'Mock Agent', 'fp_430', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 85, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts', '2026-04-30 04:53:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 15:32:55', '192.168.1.137', 'Mock Agent', 'fp_505', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-18 15:32:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 13:21:55', '192.168.1.205', 'Mock Agent', 'fp_814', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-14 13:21:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-28 05:31:55', '192.168.1.199', 'Mock Agent', 'fp_110', 'Computer', 'Safari', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-28 05:31:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 16:09:55', '192.168.1.133', 'Mock Agent', 'fp_442', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 16:09:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 08:45:55', '192.168.1.155', 'Mock Agent', 'fp_227', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-03 08:45:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 08:06:55', '192.168.1.255', 'Mock Agent', 'fp_306', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 08:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 22:20:55', '192.168.1.44', 'Mock Agent', 'fp_563', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-11 22:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-23 20:13:55', '192.168.1.143', 'Mock Agent', 'fp_879', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-23 20:13:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 04:41:55', '192.168.1.4', 'Mock Agent', 'fp_554', 'Computer', 'Edge', 'Windows', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-05 04:41:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 12:58:55', '192.168.1.192', 'Mock Agent', 'fp_239', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-15 12:58:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 20:59:55', '192.168.1.74', 'Mock Agent', 'fp_574', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-02 20:59:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-18 11:21:55', '192.168.1.45', 'Mock Agent', 'fp_518', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-18 11:21:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-27 18:44:55', '192.168.1.23', 'Mock Agent', 'fp_871', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-27 18:44:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 09:09:55', '192.168.1.5', 'Mock Agent', 'fp_865', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-16 09:09:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 19:24:55', '192.168.1.36', 'Mock Agent', 'fp_386', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-09 19:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 18:35:55', '192.168.1.228', 'Mock Agent', 'fp_272', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-28 18:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-16 11:28:55', '192.168.1.247', 'Mock Agent', 'fp_280', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-16 11:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 08:45:55', '192.168.1.250', 'Mock Agent', 'fp_527', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-24 08:45:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 10:01:55', '192.168.1.231', 'Mock Agent', 'fp_103', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-29 10:01:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 20:17:55', '192.168.1.90', 'Mock Agent', 'fp_550', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 20:17:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-17 06:19:55', '192.168.1.17', 'Mock Agent', 'fp_761', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-17 06:19:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 13:49:55', '192.168.1.246', 'Mock Agent', 'fp_887', 'Computer', 'Safari', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-06 13:49:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-15 01:13:55', '192.168.1.79', 'Mock Agent', 'fp_321', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-15 01:13:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-16 05:30:55', '192.168.1.113', 'Mock Agent', 'fp_356', 'Computer', 'Firefox', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-16 05:30:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-19 18:12:55', '192.168.1.52', 'Mock Agent', 'fp_958', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-19 18:12:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 10:10:55', '192.168.1.29', 'Mock Agent', 'fp_808', 'Computer', 'Chrome', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-29 10:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-05 14:32:55', '192.168.1.59', 'Mock Agent', 'fp_525', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-05 14:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 02:56:55', '192.168.1.249', 'Mock Agent', 'fp_786', 'Computer', 'Edge', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-05-06 02:56:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 12:25:55', '192.168.1.99', 'Mock Agent', 'fp_750', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-09 12:25:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 05:36:55', '192.168.1.50', 'Mock Agent', 'fp_774', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-20 05:36:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-02 19:44:55', '192.168.1.231', 'Mock Agent', 'fp_866', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-02 19:44:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-11 04:45:55', '192.168.1.243', 'Mock Agent', 'fp_716', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-11 04:45:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 06:21:55', '192.168.1.85', 'Mock Agent', 'fp_808', 'Computer', 'Safari', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 06:21:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 23:56:55', '192.168.1.170', 'Mock Agent', 'fp_322', 'Computer', 'Safari', 'iOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-21 23:56:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 15:53:55', '192.168.1.102', 'Mock Agent', 'fp_391', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-02 15:53:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 16:29:55', '192.168.1.154', 'Mock Agent', 'fp_840', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-08 16:29:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 04:17:55', '192.168.1.149', 'Mock Agent', 'fp_382', 'Computer', 'Safari', 'iOS', 'BLOCKED', 85, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts', '2026-04-22 04:17:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 03:35:55', '192.168.1.60', 'Mock Agent', 'fp_516', 'Computer', 'Firefox', 'Windows', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-23 03:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-26 01:27:55', '192.168.1.169', 'Mock Agent', 'fp_205', 'Computer', 'Edge', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-26 01:27:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-10 22:08:55', '192.168.1.129', 'Mock Agent', 'fp_452', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-10 22:08:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 01:14:55', '192.168.1.64', 'Mock Agent', 'fp_801', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-19 01:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 02:10:55', '192.168.1.114', 'Mock Agent', 'fp_641', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-13 02:10:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 17:04:55', '192.168.1.240', 'Mock Agent', 'fp_113', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-03 17:04:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 16:07:55', '192.168.1.223', 'Mock Agent', 'fp_747', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-06 16:07:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 23:10:55', '192.168.1.105', 'Mock Agent', 'fp_630', 'Computer', 'Chrome', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-24 23:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 06:40:55', '192.168.1.40', 'Mock Agent', 'fp_826', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-19 06:40:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 16:44:55', '192.168.1.213', 'Mock Agent', 'fp_792', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 16:44:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 11:24:55', '192.168.1.7', 'Mock Agent', 'fp_206', 'Computer', 'Safari', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-18 11:24:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 03:43:55', '192.168.1.149', 'Mock Agent', 'fp_709', 'Computer', 'Firefox', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-03 03:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 03:19:55', '192.168.1.109', 'Mock Agent', 'fp_646', 'Computer', 'Safari', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-05-06 03:19:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 23:46:55', '192.168.1.18', 'Mock Agent', 'fp_128', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-13 23:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 10:14:55', '192.168.1.165', 'Mock Agent', 'fp_965', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-11 10:14:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 02:52:55', '192.168.1.21', 'Mock Agent', 'fp_186', 'Computer', 'Edge', 'Windows', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-28 02:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-29 09:20:55', '192.168.1.232', 'Mock Agent', 'fp_555', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-29 09:20:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 20:42:55', '192.168.1.76', 'Mock Agent', 'fp_539', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 20:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 01:16:55', '192.168.1.128', 'Mock Agent', 'fp_527', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-07 01:16:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-30 03:18:55', '192.168.1.8', 'Mock Agent', 'fp_109', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-30 03:18:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-06 17:54:55', '192.168.1.60', 'Mock Agent', 'fp_421', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-06 17:54:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-18 00:20:55', '192.168.1.9', 'Mock Agent', 'fp_705', 'Computer', 'Safari', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-18 00:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 16:54:55', '192.168.1.88', 'Mock Agent', 'fp_199', 'Computer', 'Chrome', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-05-06 16:54:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 13:28:55', '192.168.1.150', 'Mock Agent', 'fp_381', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-11 13:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-10 14:40:55', '192.168.1.207', 'Mock Agent', 'fp_253', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-10 14:40:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 05:44:55', '192.168.1.108', 'Mock Agent', 'fp_200', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-12 05:44:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-19 06:24:55', '192.168.1.158', 'Mock Agent', 'fp_950', 'Computer', 'Safari', 'Linux', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-19 06:24:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 20:45:55', '192.168.1.246', 'Mock Agent', 'fp_337', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-08 20:45:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 22:36:55', '192.168.1.207', 'Mock Agent', 'fp_267', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-15 22:36:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 11:48:55', '192.168.1.103', 'Mock Agent', 'fp_988', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 11:48:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-16 09:18:55', '192.168.1.19', 'Mock Agent', 'fp_615', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-16 09:18:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-24 01:03:55', '192.168.1.121', 'Mock Agent', 'fp_696', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-24 01:03:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 02:31:55', '192.168.1.177', 'Mock Agent', 'fp_939', 'Computer', 'Firefox', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-12 02:31:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 20:12:55', '192.168.1.217', 'Mock Agent', 'fp_164', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-06 20:12:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-19 17:11:55', '192.168.1.101', 'Mock Agent', 'fp_445', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 17:11:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 02:18:55', '192.168.1.44', 'Mock Agent', 'fp_209', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-09 02:18:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 04:24:55', '192.168.1.11', 'Mock Agent', 'fp_751', 'Computer', 'Chrome', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-08 04:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-15 14:36:55', '192.168.1.196', 'Mock Agent', 'fp_390', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-15 14:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-12 08:05:55', '192.168.1.190', 'Mock Agent', 'fp_584', 'Computer', 'Edge', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-12 08:05:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 15:21:55', '192.168.1.6', 'Mock Agent', 'fp_715', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-01 15:21:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-09 13:49:55', '192.168.1.116', 'Mock Agent', 'fp_301', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-09 13:49:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 14:36:55', '192.168.1.81', 'Mock Agent', 'fp_809', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-12 14:36:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-16 07:19:55', '192.168.1.253', 'Mock Agent', 'fp_522', 'Computer', 'Safari', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-16 07:19:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-17 08:45:55', '192.168.1.181', 'Mock Agent', 'fp_390', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-17 08:45:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 03:07:55', '192.168.1.142', 'Mock Agent', 'fp_155', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-22 03:07:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-18 05:05:55', '192.168.1.212', 'Mock Agent', 'fp_684', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-18 05:05:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-30 10:33:55', '192.168.1.46', 'Mock Agent', 'fp_837', 'Computer', 'Edge', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-30 10:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 06:20:55', '192.168.1.147', 'Mock Agent', 'fp_355', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-02 06:20:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-13 00:40:55', '192.168.1.81', 'Mock Agent', 'fp_700', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-13 00:40:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 01:38:55', '192.168.1.153', 'Mock Agent', 'fp_667', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-04-27 01:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-21 09:43:55', '192.168.1.42', 'Mock Agent', 'fp_355', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-21 09:43:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-30 21:43:55', '192.168.1.147', 'Mock Agent', 'fp_197', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-30 21:43:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 13:51:55', '192.168.1.185', 'Mock Agent', 'fp_677', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-03 13:51:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 12:00:55', '192.168.1.101', 'Mock Agent', 'fp_203', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 12:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 14:03:55', '192.168.1.61', 'Mock Agent', 'fp_782', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 14:03:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 22:42:55', '192.168.1.234', 'Mock Agent', 'fp_714', 'Computer', 'Edge', 'Windows', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-03 22:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 05:45:55', '192.168.1.215', 'Mock Agent', 'fp_780', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-05-05 05:45:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 07:51:55', '192.168.1.225', 'Mock Agent', 'fp_874', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-06 07:51:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-19 18:28:55', '192.168.1.252', 'Mock Agent', 'fp_844', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-19 18:28:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 06:49:55', '192.168.1.102', 'Mock Agent', 'fp_352', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-02 06:49:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 20:32:55', '192.168.1.231', 'Mock Agent', 'fp_569', 'Computer', 'Edge', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 20:32:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 18:35:55', '192.168.1.135', 'Mock Agent', 'fp_313', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-23 18:35:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 18:57:55', '192.168.1.207', 'Mock Agent', 'fp_834', 'Computer', 'Safari', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-15 18:57:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 17:49:55', '192.168.1.36', 'Mock Agent', 'fp_756', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-07 17:49:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 17:39:55', '192.168.1.171', 'Mock Agent', 'fp_868', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 17:39:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 21:23:55', '192.168.1.139', 'Mock Agent', 'fp_508', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-05-06 21:23:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 19:33:55', '192.168.1.249', 'Mock Agent', 'fp_219', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-11 19:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 18:02:55', '192.168.1.16', 'Mock Agent', 'fp_350', 'Computer', 'Firefox', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 18:02:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 03:02:55', '192.168.1.71', 'Mock Agent', 'fp_524', 'Computer', 'Edge', 'Android', 'BLOCKED', 75, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts, Unrecognized IP address', '2026-05-01 03:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 20:27:55', '192.168.1.170', 'Mock Agent', 'fp_626', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-28 20:27:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 18:14:55', '192.168.1.203', 'Mock Agent', 'fp_817', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-06 18:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-23 17:38:55', '192.168.1.75', 'Mock Agent', 'fp_214', 'Computer', 'Safari', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-23 17:38:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 14:06:55', '192.168.1.105', 'Mock Agent', 'fp_943', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-28 14:06:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-17 00:15:55', '192.168.1.158', 'Mock Agent', 'fp_218', 'Computer', 'Chrome', 'MacOS', 'BLOCKED', 95, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-17 00:15:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-23 09:54:55', '192.168.1.226', 'Mock Agent', 'fp_828', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-23 09:54:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 02:05:55', '192.168.1.113', 'Mock Agent', 'fp_570', 'Computer', 'Edge', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-09 02:05:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-23 04:10:55', '192.168.1.202', 'Mock Agent', 'fp_862', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-23 04:10:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-06 16:02:55', '192.168.1.84', 'Mock Agent', 'fp_931', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-06 16:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 16:17:55', '192.168.1.177', 'Mock Agent', 'fp_106', 'Computer', 'Firefox', 'MacOS', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-07 16:17:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 07:16:55', '192.168.1.234', 'Mock Agent', 'fp_104', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-08 07:16:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 01:43:55', '192.168.1.141', 'Mock Agent', 'fp_201', 'Computer', 'Safari', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-26 01:43:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-28 22:39:55', '192.168.1.184', 'Mock Agent', 'fp_401', 'Computer', 'Firefox', 'Android', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-28 22:39:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-13 09:50:55', '192.168.1.244', 'Mock Agent', 'fp_595', 'Computer', 'Safari', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-13 09:50:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-22 21:57:55', '192.168.1.155', 'Mock Agent', 'fp_871', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-22 21:57:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-03 17:41:55', '192.168.1.16', 'Mock Agent', 'fp_254', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-03 17:41:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-30 07:42:55', '192.168.1.103', 'Mock Agent', 'fp_793', 'Computer', 'Safari', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-30 07:42:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-18 18:20:55', '192.168.1.11', 'Mock Agent', 'fp_384', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-18 18:20:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 21:26:55', '192.168.1.38', 'Mock Agent', 'fp_256', 'Computer', 'Chrome', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-09 21:26:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 20:36:55', '192.168.1.134', 'Mock Agent', 'fp_684', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 20:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-15 08:43:55', '192.168.1.211', 'Mock Agent', 'fp_359', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-15 08:43:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 22:45:55', '192.168.1.231', 'Mock Agent', 'fp_132', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-25 22:45:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-13 05:32:55', '192.168.1.108', 'Mock Agent', 'fp_863', 'Computer', 'Safari', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-13 05:32:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-19 05:42:55', '192.168.1.47', 'Mock Agent', 'fp_230', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 05:42:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 14:58:55', '192.168.1.13', 'Mock Agent', 'fp_304', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-09 14:58:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 19:44:55', '192.168.1.185', 'Mock Agent', 'fp_281', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-06 19:44:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 22:43:55', '192.168.1.221', 'Mock Agent', 'fp_308', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 22:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 13:59:55', '192.168.1.9', 'Mock Agent', 'fp_894', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-14 13:59:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 21:03:55', '192.168.1.64', 'Mock Agent', 'fp_418', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-23 21:03:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 21:52:55', '192.168.1.5', 'Mock Agent', 'fp_812', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-02 21:52:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 03:28:55', '192.168.1.250', 'Mock Agent', 'fp_754', 'Computer', 'Edge', 'MacOS', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-21 03:28:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 17:24:55', '192.168.1.216', 'Mock Agent', 'fp_186', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-13 17:24:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-09 12:58:55', '192.168.1.140', 'Mock Agent', 'fp_879', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-09 12:58:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 11:48:55', '192.168.1.248', 'Mock Agent', 'fp_938', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 11:48:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 03:43:55', '192.168.1.202', 'Mock Agent', 'fp_906', 'Computer', 'Safari', 'iOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-05-02 03:43:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-22 18:59:55', '192.168.1.195', 'Mock Agent', 'fp_192', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-22 18:59:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 07:21:55', '192.168.1.46', 'Mock Agent', 'fp_110', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-24 07:21:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 09:06:55', '192.168.1.19', 'Mock Agent', 'fp_248', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 09:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-06 05:45:55', '192.168.1.166', 'Mock Agent', 'fp_204', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-06 05:45:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 03:10:55', '192.168.1.30', 'Mock Agent', 'fp_591', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-09 03:10:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 08:29:55', '192.168.1.76', 'Mock Agent', 'fp_257', 'Computer', 'Safari', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-18 08:29:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 23:15:55', '192.168.1.147', 'Mock Agent', 'fp_776', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-05-01 23:15:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-06 20:17:55', '192.168.1.254', 'Mock Agent', 'fp_467', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-06 20:17:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 03:18:55', '192.168.1.174', 'Mock Agent', 'fp_867', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-29 03:18:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-18 11:52:55', '192.168.1.171', 'Mock Agent', 'fp_366', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-18 11:52:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 03:15:55', '192.168.1.139', 'Mock Agent', 'fp_535', 'Computer', 'Safari', 'Windows', 'BLOCKED', 85, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-04-09 03:15:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 13:57:55', '192.168.1.127', 'Mock Agent', 'fp_499', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-09 13:57:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-07 04:35:55', '192.168.1.125', 'Mock Agent', 'fp_761', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-07 04:35:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 18:00:55', '192.168.1.155', 'Mock Agent', 'fp_645', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-23 18:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 08:35:55', '192.168.1.95', 'Mock Agent', 'fp_168', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-05 08:35:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 01:06:55', '192.168.1.229', 'Mock Agent', 'fp_383', 'Computer', 'Edge', 'iOS', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-05-03 01:06:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 18:07:55', '192.168.1.187', 'Mock Agent', 'fp_531', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-14 18:07:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 14:25:55', '192.168.1.210', 'Mock Agent', 'fp_862', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 14:25:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 04:45:55', '192.168.1.198', 'Mock Agent', 'fp_851', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-04-24 04:45:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 20:34:55', '192.168.1.21', 'Mock Agent', 'fp_732', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-08 20:34:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 05:30:55', '192.168.1.22', 'Mock Agent', 'fp_324', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-14 05:30:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-28 16:53:55', '192.168.1.183', 'Mock Agent', 'fp_272', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-28 16:53:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-23 08:14:55', '192.168.1.113', 'Mock Agent', 'fp_415', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-23 08:14:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-15 19:58:55', '192.168.1.101', 'Mock Agent', 'fp_367', 'Computer', 'Chrome', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-15 19:58:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-16 16:29:55', '192.168.1.113', 'Mock Agent', 'fp_820', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-16 16:29:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-25 03:31:55', '192.168.1.14', 'Mock Agent', 'fp_342', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 45, 0, 3, 'Login at unusual hours, 3 recent failed login attempts', '2026-04-25 03:31:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 11:20:55', '192.168.1.247', 'Mock Agent', 'fp_790', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-13 11:20:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-23 10:08:55', '192.168.1.233', 'Mock Agent', 'fp_574', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-23 10:08:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-27 13:53:55', '192.168.1.254', 'Mock Agent', 'fp_146', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-27 13:53:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 01:06:55', '192.168.1.142', 'Mock Agent', 'fp_163', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-04-11 01:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-02 04:18:55', '192.168.1.34', 'Mock Agent', 'fp_634', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 75, 1, 2, 'New device not recognized, Login at unusual hours, 2 recent failed login attempts', '2026-05-02 04:18:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 13:24:55', '192.168.1.92', 'Mock Agent', 'fp_566', 'Computer', 'Chrome', 'Windows', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-17 13:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-20 07:02:55', '192.168.1.195', 'Mock Agent', 'fp_553', 'Computer', 'Safari', 'Android', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-20 07:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 19:39:55', '192.168.1.99', 'Mock Agent', 'fp_458', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-20 19:39:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 15:46:55', '192.168.1.88', 'Mock Agent', 'fp_358', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 15:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 15:48:55', '192.168.1.83', 'Mock Agent', 'fp_280', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-05-02 15:48:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 18:03:55', '192.168.1.227', 'Mock Agent', 'fp_951', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-19 18:03:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-01 20:33:55', '192.168.1.228', 'Mock Agent', 'fp_516', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-05-01 20:33:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 17:10:55', '192.168.1.3', 'Mock Agent', 'fp_902', 'Computer', 'Firefox', 'Android', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-21 17:10:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 13:26:55', '192.168.1.139', 'Mock Agent', 'fp_575', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-11 13:26:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 22:38:55', '192.168.1.53', 'Mock Agent', 'fp_627', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-14 22:38:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-22 03:52:55', '192.168.1.26', 'Mock Agent', 'fp_963', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-22 03:52:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 10:08:55', '192.168.1.56', 'Mock Agent', 'fp_790', 'Computer', 'Edge', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 10:08:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 12:06:55', '192.168.1.92', 'Mock Agent', 'fp_469', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 12:06:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 04:33:55', '192.168.1.124', 'Mock Agent', 'fp_713', 'Computer', 'Edge', 'Android', 'BLOCKED', 65, 1, 0, 'New device not recognized, Login at unusual hours, Unrecognized IP address', '2026-04-06 04:33:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-04 19:00:55', '192.168.1.99', 'Mock Agent', 'fp_510', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-05-04 19:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 03:04:55', '192.168.1.55', 'Mock Agent', 'fp_547', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-05-06 03:04:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 01:57:55', '192.168.1.104', 'Mock Agent', 'fp_209', 'Computer', 'Safari', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-25 01:57:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 07:20:55', '192.168.1.47', 'Mock Agent', 'fp_506', 'Computer', 'Firefox', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-19 07:20:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-13 16:02:55', '192.168.1.78', 'Mock Agent', 'fp_550', 'Computer', 'Edge', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-13 16:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-11 05:46:55', '192.168.1.31', 'Mock Agent', 'fp_364', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-11 05:46:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-27 13:54:55', '192.168.1.235', 'Mock Agent', 'fp_474', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-27 13:54:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-06 18:11:55', '192.168.1.49', 'Mock Agent', 'fp_324', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-06 18:11:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 23:50:55', '192.168.1.74', 'Mock Agent', 'fp_595', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-18 23:50:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 08:19:55', '192.168.1.73', 'Mock Agent', 'fp_590', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-09 08:19:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-15 13:34:55', '192.168.1.171', 'Mock Agent', 'fp_732', 'Computer', 'Chrome', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-15 13:34:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 16:08:55', '192.168.1.33', 'Mock Agent', 'fp_847', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-26 16:08:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-28 05:36:55', '192.168.1.70', 'Mock Agent', 'fp_409', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 05:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 12:28:55', '192.168.1.154', 'Mock Agent', 'fp_461', 'Computer', 'Safari', 'Windows', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-19 12:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 15:14:55', '192.168.1.60', 'Mock Agent', 'fp_438', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-05-04 15:14:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-02 11:01:55', '192.168.1.50', 'Mock Agent', 'fp_803', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-02 11:01:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-09 04:35:55', '192.168.1.58', 'Mock Agent', 'fp_781', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-09 04:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 10:49:55', '192.168.1.86', 'Mock Agent', 'fp_799', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-09 10:49:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-15 18:31:55', '192.168.1.35', 'Mock Agent', 'fp_943', 'Computer', 'Firefox', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-15 18:31:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 10:36:55', '192.168.1.235', 'Mock Agent', 'fp_871', 'Computer', 'Safari', 'Android', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-25 10:36:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 05:38:55', '192.168.1.249', 'Mock Agent', 'fp_418', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-21 05:38:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-10 19:29:55', '192.168.1.79', 'Mock Agent', 'fp_769', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-10 19:29:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-13 05:06:55', '192.168.1.137', 'Mock Agent', 'fp_274', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-13 05:06:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 21:01:55', '192.168.1.223', 'Mock Agent', 'fp_143', 'Computer', 'Chrome', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-29 21:01:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-24 03:37:55', '192.168.1.233', 'Mock Agent', 'fp_963', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-24 03:37:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-21 12:57:55', '192.168.1.142', 'Mock Agent', 'fp_123', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-21 12:57:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-22 07:42:55', '192.168.1.35', 'Mock Agent', 'fp_378', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-22 07:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 21:18:55', '192.168.1.53', 'Mock Agent', 'fp_663', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-19 21:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 14:02:55', '192.168.1.198', 'Mock Agent', 'fp_131', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-04-19 14:02:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 06:15:55', '192.168.1.23', 'Mock Agent', 'fp_883', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 06:15:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-20 23:50:55', '192.168.1.193', 'Mock Agent', 'fp_261', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-20 23:50:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 20:20:55', '192.168.1.116', 'Mock Agent', 'fp_421', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-24 20:20:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-22 06:15:55', '192.168.1.147', 'Mock Agent', 'fp_690', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-22 06:15:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 13:24:55', '192.168.1.217', 'Mock Agent', 'fp_350', 'Computer', 'Chrome', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-02 13:24:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 23:51:55', '192.168.1.28', 'Mock Agent', 'fp_129', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-26 23:51:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 17:01:55', '192.168.1.27', 'Mock Agent', 'fp_275', 'Computer', 'Firefox', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-11 17:01:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-25 16:37:55', '192.168.1.26', 'Mock Agent', 'fp_354', 'Computer', 'Chrome', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-25 16:37:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-15 04:09:55', '192.168.1.131', 'Mock Agent', 'fp_919', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-15 04:09:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 00:20:55', '192.168.1.206', 'Mock Agent', 'fp_394', 'Computer', 'Edge', 'Linux', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-29 00:20:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-14 05:54:55', '192.168.1.16', 'Mock Agent', 'fp_347', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-14 05:54:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-25 05:27:55', '192.168.1.206', 'Mock Agent', 'fp_335', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-25 05:27:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 03:04:55', '192.168.1.141', 'Mock Agent', 'fp_813', 'Computer', 'Safari', 'iOS', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-04-11 03:04:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 22:13:55', '192.168.1.162', 'Mock Agent', 'fp_495', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-18 22:13:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 03:31:55', '192.168.1.107', 'Mock Agent', 'fp_165', 'Computer', 'Safari', 'Linux', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-24 03:31:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-06 03:37:55', '192.168.1.65', 'Mock Agent', 'fp_733', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 45, 0, 2, 'Login at unusual hours, 2 recent failed login attempts, Unrecognized IP address', '2026-05-06 03:37:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 07:54:55', '192.168.1.49', 'Mock Agent', 'fp_884', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 07:54:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 12:11:55', '192.168.1.191', 'Mock Agent', 'fp_281', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-26 12:11:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-04 21:00:55', '192.168.1.61', 'Mock Agent', 'fp_749', 'Computer', 'Chrome', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 21:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-16 22:38:55', '192.168.1.182', 'Mock Agent', 'fp_691', 'Computer', 'Edge', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-16 22:38:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 17:54:55', '192.168.1.238', 'Mock Agent', 'fp_549', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-30 17:54:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 15:11:55', '192.168.1.82', 'Mock Agent', 'fp_121', 'Computer', 'Firefox', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-03 15:11:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 15:08:55', '192.168.1.247', 'Mock Agent', 'fp_693', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-01 15:08:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-15 12:08:55', '192.168.1.126', 'Mock Agent', 'fp_850', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 60, 0, 2, 'New device not recognized, 2 recent failed login attempts', '2026-04-15 12:08:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 01:02:55', '192.168.1.11', 'Mock Agent', 'fp_836', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-14 01:02:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 04:09:55', '192.168.1.207', 'Mock Agent', 'fp_150', 'Computer', 'Safari', 'Android', 'BLOCKED', 65, 1, 1, 'New device not recognized, Login at unusual hours, 1 recent failed login attempts', '2026-05-06 04:09:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 14:50:55', '192.168.1.122', 'Mock Agent', 'fp_845', 'Computer', 'Safari', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-03 14:50:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-29 21:14:55', '192.168.1.255', 'Mock Agent', 'fp_356', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-29 21:14:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 22:52:55', '192.168.1.62', 'Mock Agent', 'fp_357', 'Computer', 'Firefox', 'iOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-01 22:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 04:59:55', '192.168.1.236', 'Mock Agent', 'fp_497', 'Computer', 'Edge', 'iOS', 'BLOCKED', 95, 1, 3, 'New device not recognized, Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-05-03 04:59:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-26 19:07:55', '192.168.1.143', 'Mock Agent', 'fp_658', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-26 19:07:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-07 15:37:55', '192.168.1.255', 'Mock Agent', 'fp_599', 'Computer', 'Safari', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-07 15:37:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 22:56:55', '192.168.1.156', 'Mock Agent', 'fp_767', 'Computer', 'Safari', 'Linux', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-06 22:56:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-13 05:00:55', '192.168.1.249', 'Mock Agent', 'fp_263', 'Computer', 'Edge', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 05:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-16 06:16:55', '192.168.1.149', 'Mock Agent', 'fp_128', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-16 06:16:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-09 23:00:55', '192.168.1.228', 'Mock Agent', 'fp_284', 'Computer', 'Firefox', 'Windows', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-09 23:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 07:17:55', '192.168.1.75', 'Mock Agent', 'fp_561', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-24 07:17:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 08:32:55', '192.168.1.165', 'Mock Agent', 'fp_669', 'Computer', 'Edge', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-05-03 08:32:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-10 00:51:55', '192.168.1.151', 'Mock Agent', 'fp_240', 'Computer', 'Safari', 'Android', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-10 00:51:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-10 05:52:55', '192.168.1.164', 'Mock Agent', 'fp_910', 'Computer', 'Edge', 'Android', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-10 05:52:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-22 01:48:55', '192.168.1.252', 'Mock Agent', 'fp_341', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 25, 0, 1, 'Login at unusual hours, 1 recent failed login attempts', '2026-04-22 01:48:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-30 07:28:55', '192.168.1.47', 'Mock Agent', 'fp_342', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-30 07:28:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 11:57:55', '192.168.1.65', 'Mock Agent', 'fp_243', 'Computer', 'Firefox', 'iOS', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-05-04 11:57:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 11:18:55', '192.168.1.52', 'Mock Agent', 'fp_385', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-20 11:18:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-01 18:57:55', '192.168.1.125', 'Mock Agent', 'fp_775', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-01 18:57:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-16 16:34:55', '192.168.1.125', 'Mock Agent', 'fp_450', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-16 16:34:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-27 08:50:55', '192.168.1.41', 'Mock Agent', 'fp_426', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-27 08:50:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-19 19:15:55', '192.168.1.4', 'Mock Agent', 'fp_474', 'Computer', 'Safari', 'Android', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 19:15:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-09 16:20:55', '192.168.1.90', 'Mock Agent', 'fp_634', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-09 16:20:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-24 11:36:55', '192.168.1.164', 'Mock Agent', 'fp_698', 'Computer', 'Safari', 'Windows', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-24 11:36:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-02 03:35:55', '192.168.1.178', 'Mock Agent', 'fp_374', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 55, 0, 0, 'New device not recognized, Login at unusual hours', '2026-05-02 03:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-04 08:28:55', '192.168.1.90', 'Mock Agent', 'fp_684', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-04 08:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-18 10:33:55', '192.168.1.230', 'Mock Agent', 'fp_829', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-18 10:33:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-16 15:59:55', '192.168.1.252', 'Mock Agent', 'fp_866', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-16 15:59:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-03 06:42:55', '192.168.1.202', 'Mock Agent', 'fp_722', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-03 06:42:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-08 14:36:55', '192.168.1.183', 'Mock Agent', 'fp_143', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 14:36:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 14:37:55', '192.168.1.21', 'Mock Agent', 'fp_561', 'Computer', 'Chrome', 'Windows', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-13 14:37:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 11:57:55', '192.168.1.191', 'Mock Agent', 'fp_710', 'Computer', 'Edge', 'Android', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 11:57:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-04 11:03:55', '192.168.1.158', 'Mock Agent', 'fp_200', 'Computer', 'Chrome', 'iOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-04 11:03:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-22 22:21:55', '192.168.1.238', 'Mock Agent', 'fp_986', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-22 22:21:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-02 19:35:55', '192.168.1.255', 'Mock Agent', 'fp_529', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 30, 0, 3, '3 recent failed login attempts', '2026-05-02 19:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 08:50:55', '192.168.1.14', 'Mock Agent', 'fp_198', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-14 08:50:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-14 23:44:55', '192.168.1.253', 'Mock Agent', 'fp_662', 'Computer', 'Chrome', 'Android', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-14 23:44:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-29 11:24:55', '192.168.1.211', 'Mock Agent', 'fp_815', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-29 11:24:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-06 14:14:55', '192.168.1.208', 'Mock Agent', 'fp_536', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-04-06 14:14:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 07:22:55', '192.168.1.104', 'Mock Agent', 'fp_939', 'Computer', 'Edge', 'Linux', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-05-03 07:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-26 19:04:55', '192.168.1.19', 'Mock Agent', 'fp_654', 'Computer', 'Edge', 'Linux', 'BLOCKED', 70, 1, 3, 'New device not recognized, 3 recent failed login attempts', '2026-04-26 19:04:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-05 17:53:55', '192.168.1.209', 'Mock Agent', 'fp_110', 'Computer', 'Firefox', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-05 17:53:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-27 23:53:55', '192.168.1.233', 'Mock Agent', 'fp_716', 'Computer', 'Chrome', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-27 23:53:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 19:07:55', '192.168.1.13', 'Mock Agent', 'fp_897', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-20 19:07:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-01 12:25:55', '192.168.1.120', 'Mock Agent', 'fp_139', 'Computer', 'Edge', 'Linux', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-01 12:25:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 20:32:55', '192.168.1.10', 'Mock Agent', 'fp_647', 'Computer', 'Safari', 'Linux', 'SUCCESS', 20, 0, 1, '1 recent failed login attempts, Unrecognized IP address', '2026-04-20 20:32:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-21 17:29:55', '192.168.1.72', 'Mock Agent', 'fp_285', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-21 17:29:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-12 15:00:55', '192.168.1.76', 'Mock Agent', 'fp_941', 'Computer', 'Safari', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-12 15:00:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-04 07:55:55', '192.168.1.143', 'Mock Agent', 'fp_128', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 20, 0, 2, '2 recent failed login attempts', '2026-05-04 07:55:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 17:04:55', '192.168.1.84', 'Mock Agent', 'fp_715', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-12 17:04:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 23:52:55', '192.168.1.162', 'Mock Agent', 'fp_107', 'Computer', 'Edge', 'Windows', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-30 23:52:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 23:42:55', '192.168.1.22', 'Mock Agent', 'fp_375', 'Computer', 'Firefox', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-14 23:42:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 23:10:55', '192.168.1.255', 'Mock Agent', 'fp_185', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 3, '3 recent failed login attempts, Unrecognized IP address', '2026-04-29 23:10:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-03 12:22:55', '192.168.1.6', 'Mock Agent', 'fp_942', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-03 12:22:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-18 13:28:55', '192.168.1.170', 'Mock Agent', 'fp_634', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-18 13:28:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-24 06:31:55', '192.168.1.30', 'Mock Agent', 'fp_976', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-24 06:31:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-19 06:00:55', '192.168.1.158', 'Mock Agent', 'fp_392', 'Computer', 'Edge', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-19 06:00:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 09:56:55', '192.168.1.163', 'Mock Agent', 'fp_571', 'Computer', 'Firefox', 'Windows', 'BLOCKED', 80, 1, 3, 'New device not recognized, 3 recent failed login attempts, Unrecognized IP address', '2026-04-14 09:56:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-17 14:28:55', '192.168.1.20', 'Mock Agent', 'fp_920', 'Computer', 'Chrome', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-17 14:28:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-06 07:35:55', '192.168.1.157', 'Mock Agent', 'fp_986', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-05-06 07:35:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-06 18:39:55', '192.168.1.237', 'Mock Agent', 'fp_595', 'Computer', 'Edge', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-06 18:39:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-11 01:08:55', '192.168.1.180', 'Mock Agent', 'fp_708', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-11 01:08:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 20:55:55', '192.168.1.205', 'Mock Agent', 'fp_849', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-13 20:55:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-19 07:35:55', '192.168.1.169', 'Mock Agent', 'fp_979', 'Computer', 'Edge', 'iOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-04-19 07:35:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-05-04 06:58:55', '192.168.1.13', 'Mock Agent', 'fp_779', 'Computer', 'Safari', 'MacOS', 'BLOCKED', 70, 1, 2, 'New device not recognized, 2 recent failed login attempts, Unrecognized IP address', '2026-05-04 06:58:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-09 06:13:55', '192.168.1.211', 'Mock Agent', 'fp_510', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-09 06:13:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-30 06:30:55', '192.168.1.96', 'Mock Agent', 'fp_789', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 60, 0, 1, 'New device not recognized, 1 recent failed login attempts, Unrecognized IP address', '2026-04-30 06:30:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-08 08:17:55', '192.168.1.75', 'Mock Agent', 'fp_443', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-08 08:17:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-23 08:36:55', '192.168.1.26', 'Mock Agent', 'fp_800', 'Computer', 'Edge', 'Windows', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-23 08:36:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-15 17:14:55', '192.168.1.204', 'Mock Agent', 'fp_908', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-15 17:14:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-05-05 19:45:55', '192.168.1.29', 'Mock Agent', 'fp_650', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-05 19:45:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-29 17:56:55', '192.168.1.205', 'Mock Agent', 'fp_409', 'Computer', 'Chrome', 'MacOS', 'MFA_CHALLENGE', 30, 0, 2, '2 recent failed login attempts, Unrecognized IP address', '2026-04-29 17:56:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-21 13:43:55', '192.168.1.221', 'Mock Agent', 'fp_550', 'Computer', 'Chrome', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-21 13:43:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-29 12:33:55', '192.168.1.131', 'Mock Agent', 'fp_817', 'Computer', 'Safari', 'MacOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-29 12:33:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-05 08:40:55', '192.168.1.22', 'Mock Agent', 'fp_162', 'Computer', 'Edge', 'iOS', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-05-05 08:40:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-03 12:54:55', '192.168.1.200', 'Mock Agent', 'fp_674', 'Computer', 'Edge', 'Linux', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-05-03 12:54:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-20 09:42:55', '192.168.1.205', 'Mock Agent', 'fp_700', 'Computer', 'Edge', 'iOS', 'SUCCESS', 0, 0, 0, 'Normal login behavior', '2026-04-20 09:42:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-05-06 17:54:55', '192.168.1.19', 'Mock Agent', 'fp_974', 'Computer', 'Safari', 'Windows', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-05-06 17:54:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-14 04:46:55', '192.168.1.34', 'Mock Agent', 'fp_250', 'Computer', 'Edge', 'MacOS', 'SUCCESS', 15, 0, 0, 'Login at unusual hours', '2026-04-14 04:46:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-05-01 12:02:55', '192.168.1.118', 'Mock Agent', 'fp_584', 'Computer', 'Safari', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-01 12:02:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-07 03:54:55', '192.168.1.43', 'Mock Agent', 'fp_708', 'Computer', 'Firefox', 'Android', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-07 03:54:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-11 06:12:55', '192.168.1.105', 'Mock Agent', 'fp_318', 'Computer', 'Edge', 'Windows', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-11 06:12:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-14 15:30:55', '192.168.1.244', 'Mock Agent', 'fp_625', 'Computer', 'Edge', 'iOS', 'SUCCESS', 10, 0, 1, '1 recent failed login attempts', '2026-04-14 15:30:55', 'Da Nang, Vietnam', 'Da Nang', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-05-03 08:07:55', '192.168.1.242', 'Mock Agent', 'fp_571', 'Computer', 'Safari', 'iOS', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-05-03 08:07:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(2, '2026-04-08 04:52:55', '192.168.1.48', 'Mock Agent', 'fp_664', 'Computer', 'Safari', 'MacOS', 'MFA_CHALLENGE', 55, 0, 3, 'Login at unusual hours, 3 recent failed login attempts, Unrecognized IP address', '2026-04-08 04:52:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(5, '2026-04-07 23:44:55', '192.168.1.106', 'Mock Agent', 'fp_843', 'Computer', 'Edge', 'Linux', 'SUCCESS', 10, 0, 0, 'Unrecognized IP address', '2026-04-07 23:44:55', 'Ashburn, United States', 'Ashburn', 'United States');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-28 16:52:55', '192.168.1.239', 'Mock Agent', 'fp_250', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-28 16:52:55', 'Hanoi, Vietnam', 'Hanoi', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-12 07:40:55', '192.168.1.82', 'Mock Agent', 'fp_171', 'Computer', 'Chrome', 'Android', 'MFA_CHALLENGE', 40, 0, 0, 'New device not recognized', '2026-04-12 07:40:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(1, '2026-04-07 04:11:55', '192.168.1.33', 'Mock Agent', 'fp_348', 'Computer', 'Firefox', 'MacOS', 'SUCCESS', 25, 0, 0, 'Login at unusual hours, Unrecognized IP address', '2026-04-07 04:11:55', 'Ho Chi Minh, Vietnam', 'Ho Chi Minh', 'Vietnam');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(3, '2026-04-13 11:44:55', '192.168.1.75', 'Mock Agent', 'fp_800', 'Computer', 'Safari', 'Linux', 'MFA_CHALLENGE', 50, 0, 1, 'New device not recognized, 1 recent failed login attempts', '2026-04-13 11:44:55', 'Tokyo, Japan', 'Tokyo', 'Japan');
INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
(4, '2026-04-25 14:31:55', '192.168.1.191', 'Mock Agent', 'fp_110', 'Computer', 'Firefox', 'Linux', 'MFA_CHALLENGE', 50, 0, 0, 'New device not recognized, Unrecognized IP address', '2026-04-25 14:31:55', 'Tokyo, Japan', 'Tokyo', 'Japan');