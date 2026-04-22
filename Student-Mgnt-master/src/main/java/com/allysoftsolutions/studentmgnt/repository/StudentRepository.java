package com.allysoftsolutions.studentmgnt.repository;

import org.springframework.data.repository.CrudRepository;

import com.allysoftsolutions.studentmgnt.beans.Student;

public interface StudentRepository extends CrudRepository<Student, Long>{
    
}
