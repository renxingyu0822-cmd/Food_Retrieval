package dafei.service;

import dafei.mapper.foodImageInformationMapper;
import dafei.pojo.ImageCount;
import dafei.pojo.foodImageInformation;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class foodImageInformationService {

    //一级图片检索
    public List<foodImageInformation> getByFTag(int fTag)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();

        foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);

        List<foodImageInformation> d = mapper.getByFTag(fTag);
        return d;
    }
    //二级图片检索
    public List<foodImageInformation> getBySTag(int fTag,int sTag)
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();

        foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);

        List<foodImageInformation> d = mapper.getBySTag(fTag,sTag);
        return d;
    }
    //好友分享图片检索
     public List<foodImageInformation> getByfriendsId(int friendId1, int friendId2)
     {
         SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
         SqlSession sqlSession = factory.openSession();
         foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);
         List<foodImageInformation> d = mapper.getByfriendsId(friendId1,friendId2);
         return d;

     }
     //获取所有图片
     public List<foodImageInformation> getAllImage()
     {
         SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
         SqlSession sqlSession = factory.openSession();

         foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);

         List<foodImageInformation> d = mapper.getAllImage();
         return d;
     }

    public boolean deleteByImageId(int imageId)
    {
        try {
            SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
            SqlSession sqlSession = factory.openSession();
            foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);
            mapper.deleteByImageId(imageId);
            sqlSession.commit();
            sqlSession.close();
            return true; // 如果成功删除
        } catch (Exception e) {
            e.printStackTrace();
            return false; // 如果删除失败
        }
    }

    public List<ImageCount> getCountMessage()
    {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        foodImageInformationMapper mapper = sqlSession.getMapper(foodImageInformationMapper.class);
        List<ImageCount> d = mapper.getCountMessage();
        return d;
    }

    public foodImageInformation getById(int imageId) {
        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        foodImageInformation img = sqlSession.getMapper(foodImageInformationMapper.class).selectById(imageId);
        sqlSession.close();
        return img;
    }

}
