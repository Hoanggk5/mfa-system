package com.mfasystem.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.scheduling.concurrent.ThreadPoolTaskExecutor;

import java.util.concurrent.Executor;

@Configuration
@EnableAsync // Bật tính năng chạy bất đồng bộ
public class AsyncConfig {

    @Bean(name = "logTaskExecutor")
    public Executor logTaskExecutor() {
        ThreadPoolTaskExecutor executor = new ThreadPoolTaskExecutor();
        executor.setCorePoolSize(10); // Số luồng luôn duy trì
        executor.setMaxPoolSize(50); // Số luồng tối đa khi cao điểm
        executor.setQueueCapacity(500); // Hàng đợi chứa tối đa 500 log nếu các luồng đang bận
        executor.setThreadNamePrefix("LogThread-");
        executor.initialize();
        return executor;
    }
}