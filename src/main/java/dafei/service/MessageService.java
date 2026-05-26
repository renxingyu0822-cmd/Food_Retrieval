package dafei.service;

import dafei.mapper.MessageMapper;
import dafei.pojo.Message;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class MessageService {

    public void send(int senderId, int receiverId, String content) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession session = factory.openSession();
        Message msg = new Message();
        msg.setSenderId(senderId);
        msg.setReceiverId(receiverId);
        msg.setContent(content);
        session.getMapper(MessageMapper.class).insert(msg);
        session.commit();
        session.close();
    }

    public void sendImage(int senderId, int receiverId, String imagePath, int imageId) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession session = factory.openSession();
        Message msg = new Message();
        msg.setSenderId(senderId);
        msg.setReceiverId(receiverId);
        msg.setContent("[image]");
        msg.setImageData(imagePath);
        msg.setImageRef(imageId);
        session.getMapper(MessageMapper.class).insert(msg);
        session.commit();
        session.close();
    }

    public List<Message> getHistory(int userId, int friendId) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession session = factory.openSession();
        List<Message> list = session.getMapper(MessageMapper.class).getHistory(userId, friendId);
        session.close();
        return list;
    }

    public List<Message> getNewMessages(int userId, int friendId, int afterId) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession session = factory.openSession();
        List<Message> list = session.getMapper(MessageMapper.class).getNewMessages(userId, friendId, afterId);
        session.close();
        return list;
    }
}
