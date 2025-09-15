package com.lms.repository;

import java.util.List;
import java.util.Map;

public interface TestSubmissionRepositoryCustom {
    List<Map<String, Object>> findAllSubmissionsWithDetails();
}
