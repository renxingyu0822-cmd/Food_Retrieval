package dafei.service;

import dafei.mapper.consumerCollectionsMapper;
import dafei.mapper.friendListMapper;
import dafei.pojo.foodImageInformation;
import dafei.pojo.friendList;
import dafei.pojo.newfriend;
import dafei.pojo.sharedPicture;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class friendListService {

    public List<friendList> selectByConsumerId(int consumerId)
    {

        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();

        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);

        List<friendList> d = mapper.selectByConsumerId(consumerId);

        return d;

    }

    public void addShareImage(sharedPicture add)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);

        mapper.addShareImage(add);
        sqlSession.commit();
        sqlSession.close();
    }

    public int getRelationshipIdByFriendsId(int friendId1,int friendId2)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();

        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);

        int result = mapper.getRelationshipIdByFriendsId(friendId1,friendId2);
        return result;
    }


    public void deleteByRelationship(int relationshipId)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);
        mapper.deleteByRelationship(relationshipId);
        sqlSession.commit();
        sqlSession.close();
    }


    public void deleteRelationshipInSharedpicture(int relationshipId)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);
        mapper.deleteRelationshipInSharedpicture(relationshipId);
        sqlSession.commit();
        sqlSession.close();
    }

    public void addFriends(newfriend add)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        friendListMapper mapper = sqlSession.getMapper(friendListMapper.class);
        mapper.addFriends(add);
        sqlSession.commit();
        sqlSession.close();
    }


}
