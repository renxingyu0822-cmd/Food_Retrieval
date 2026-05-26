package dafei.mapper;

import dafei.pojo.Message;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface MessageMapper {
    void insert(Message message);
    List<Message> getHistory(@Param("userId") int userId, @Param("friendId") int friendId);
    List<Message> getNewMessages(@Param("userId") int userId, @Param("friendId") int friendId, @Param("afterId") int afterId);
}
