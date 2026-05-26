package dafei.mapper;


import dafei.pojo.Consumer;
import org.apache.ibatis.annotations.Param;

import java.util.List;


public interface ConsumerMapper {

    Consumer selectByPassword(@Param("consumerName") String consumerName, @Param("password") String password);

    Consumer selectByUsername(String consumerName);

    void add(Consumer add);

    List<Consumer> selectAll();

    Consumer selectById(int consumerId);

    void consumerupdate(Consumer consumer);

    void deleteById(int consumerId);

    void payById(@Param("consumerId") int consumerId, @Param("money") int money);

    void updateAvatar(@Param("consumerId") int consumerId, @Param("avatar") String avatar);



}
