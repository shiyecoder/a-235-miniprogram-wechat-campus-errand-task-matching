package com.ruoyi.stuhelp.service;

import java.util.List;
import com.ruoyi.stuhelp.domain.StudentsHelp;
import com.ruoyi.stuhelp.domain.vo.StudentCategoryHelpVo;

/**
 * 校园公益Service接口
 * 
 * @author atzxc
 * @date 2024-04-16
 */
public interface IStudentsHelpService 
{
    /**
     * 查询校园公益
     * 
     * @param shelpId 校园公益主键
     * @return 校园公益
     */
    public StudentCategoryHelpVo selectStudentsHelpByShelpId(Long shelpId);
//    public StudentsHelp selectStudentsHelpByShelpId(Long shelpId);

    /**
     * 查询校园公益列表
     * 
     * @param studentsHelp 校园公益
     * @return 校园公益集合
     */
    public List<StudentsHelp> selectStudentsHelpList(StudentsHelp studentsHelp);

    /**
     * 新增校园公益
     * 
     * @param studentsHelp 校园公益
     * @return 结果
     */
    public int insertStudentsHelp(StudentsHelp studentsHelp);

    /**
     * 修改校园公益
     * 
     * @param studentsHelp 校园公益
     * @return 结果
     */
    public int updateStudentsHelp(StudentsHelp studentsHelp);

    /**
     * 批量删除校园公益
     * 
     * @param shelpIds 需要删除的校园公益主键集合
     * @return 结果
     */
    public int deleteStudentsHelpByShelpIds(Long[] shelpIds);

    /**
     * 删除校园公益信息
     * 
     * @param shelpId 校园公益主键
     * @return 结果
     */
    public int deleteStudentsHelpByShelpId(Long shelpId);

    /**
     * 多表联合 - 查询列表 我要转卖 和 失物招领 的 表 以及 分类表 和 状态表
     *
     * @param studentCategoryHelpVo
     * @return 结果
     */
    public List<StudentCategoryHelpVo> selectStudentsAndCategoryHelpList(StudentCategoryHelpVo studentCategoryHelpVo);

















}
