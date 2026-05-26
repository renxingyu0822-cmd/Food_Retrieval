package dafei.service;

import dafei.mapper.consumerCollectionsMapper;
import dafei.pojo.ConsumerCollections;
import dafei.pojo.Manager;
import dafei.pojo.foodImageInformation;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class consumerCollectionsService {

    public List<foodImageInformation> selectByConsumerId(int consumerId)
    {

        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        consumerCollectionsMapper mapper = sqlSession.getMapper(consumerCollectionsMapper.class);

        List<foodImageInformation> d = mapper.selectByConsumerId(consumerId);

        return d;

    }

    public void add (ConsumerCollections add)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        consumerCollectionsMapper mapper = sqlSession.getMapper(consumerCollectionsMapper.class);

        mapper.add(add);
        sqlSession.commit();
        sqlSession.close();
    }

    public ConsumerCollections repeatOrNot(int consumerId,int imageId)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        consumerCollectionsMapper mapper = sqlSession.getMapper(consumerCollectionsMapper.class);

        ConsumerCollections result = mapper.repeatOrNot(consumerId,imageId);
        return  result;
    }

    public void deleteById(int consumerId,int imageId)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        consumerCollectionsMapper mapper = sqlSession.getMapper(consumerCollectionsMapper.class);
        mapper.deleteById(consumerId,imageId);
        sqlSession.commit();
        sqlSession.close();
    }

}
