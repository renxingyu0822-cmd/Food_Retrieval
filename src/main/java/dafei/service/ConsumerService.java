package dafei.service;

import dafei.mapper.ConsumerMapper;
import dafei.pojo.Consumer;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class ConsumerService {

    public List<Consumer> selectAll(){
        //调用Consumermapper.selectAll()
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        List<Consumer> consumers = mapper.selectAll();
        return consumers;
    }

    public void add(Consumer consumer)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        mapper.add(consumer);
        sqlSession.commit();
        sqlSession.close();
    }

    public Consumer selectByPassword(String consumerName, String password)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        Consumer cons = mapper.selectByPassword(consumerName,password);
        return cons;
    }

    public Consumer selectById(int consumerId){
        //调用Consumermapper.selectAll()
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        Consumer consumers = mapper.selectById(consumerId);
        return consumers;
    }

    public void consumerupdate(Consumer consumer)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        mapper.consumerupdate(consumer);
        sqlSession.commit();
        sqlSession.close();
    };

    public void deleteById(int consumerId)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        mapper.deleteById(consumerId);
        sqlSession.commit();
        sqlSession.close();
    }

    public void updateAvatar(int consumerId, String avatarPath) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        mapper.updateAvatar(consumerId, avatarPath);
        sqlSession.commit();
        sqlSession.close();
    }

    public void payById(int consumerId,int money)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ConsumerMapper mapper = sqlSession.getMapper(ConsumerMapper.class);
        mapper.payById(consumerId,money);
        sqlSession.commit();
        sqlSession.close();
    }



}
