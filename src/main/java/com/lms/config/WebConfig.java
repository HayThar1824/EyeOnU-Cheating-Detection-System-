package com.lms.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

	@Override
	public void addResourceHandlers(ResourceHandlerRegistry registry) {
	    // Students
	    registry.addResourceHandler("/student/**")
	            .addResourceLocations("file:///C:/lms-uploads/student/");

	    // Teachers
	    registry.addResourceHandler("/teacher/**")
	            .addResourceLocations("file:///C:/lms-uploads/teacher/");

	    // Admins
	    registry.addResourceHandler("/admin/**")
	            .addResourceLocations("file:///C:/lms-uploads/admin/");
	}
}
