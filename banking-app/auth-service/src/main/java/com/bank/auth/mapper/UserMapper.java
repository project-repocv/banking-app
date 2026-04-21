package com.bank.auth.mapper;

import com.bank.auth.dto.UserResponse;
import com.bank.auth.entity.User;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface UserMapper {
    
    @Mapping(target = "role", expression = "java(user.getRole().name())")
    UserResponse toDto(User user);
}
