package dafei.mapper;


import dafei.pojo.Manager;
import org.apache.ibatis.annotations.Param;

public interface ManagerMapper {

    //管理员登录
    Manager selectByManagerId(@Param("managerName") String consumerName, @Param("managerPassword") String password);

}
