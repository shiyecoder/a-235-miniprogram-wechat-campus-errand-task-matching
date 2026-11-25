package com.ruoyi.university.service;

import java.util.List;
import com.ruoyi.university.domain.UniversityCampus;
import com.ruoyi.university.domain.UniversityCampusVo;

/**
 * 校区Service接口
 * 
 * @author atzx
 * @date 2024-04-14
 */
public interface IUniversityCampusService 
{
    /**
     * 查询校区
     * 
     * @param campusId 校区主键
     * @return 校区
     */
    public UniversityCampusVo selectUniversityCampusByCampusId(Long campusId);
//    public UniversityCampus selectUniversityCampusByCampusId(Long campusId);

    /**
     * 查询校区列表
     * 
     * @param universityCampus 校区
     * @return 校区集合
     */
    public List<UniversityCampus> selectUniversityCampusList(UniversityCampus universityCampus);

    /**
     * 新增校区
     * 
     * @param universityCampus 校区
     * @return 结果
     */
    public int insertUniversityCampus(UniversityCampus universityCampus);

    /**
     * 修改校区
     * 
     * @param universityCampus 校区
     * @return 结果
     */
    public int updateUniversityCampus(UniversityCampus universityCampus);

    /**
     * 批量删除校区
     * 
     * @param campusIds 需要删除的校区主键集合
     * @return 结果
     */
    public int deleteUniversityCampusByCampusIds(Long[] campusIds);

    /**
     * 删除校区信息
     * 
     * @param campusId 校区主键
     * @return 结果
     */
    public int deleteUniversityCampusByCampusId(Long campusId);
    //============================================================================

    /**
     * 查询校区列表
     *
     * @param universityCampusVo 校区
     * @return 校区集合
     */
    public List<UniversityCampusVo> selectUniversityCampusList(UniversityCampusVo universityCampusVo);

}
