package com.ruoyi.web.controller.loop;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.loop.domain.LoopAdvertisement;
import com.ruoyi.loop.service.ILoopAdvertisementService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 轮播图管理Controller
 * 
 * @author atzcx
 * @date 2024-04-15
 */
@RestController
@RequestMapping("/loop/advertisement")
public class LoopAdvertisementController extends BaseController
{
    @Autowired
    private ILoopAdvertisementService loopAdvertisementService;

    /**
     * 查询轮播图管理列表
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:list')")
    @GetMapping("/list")
    public TableDataInfo list(LoopAdvertisement loopAdvertisement)
    {
        startPage();
        List<LoopAdvertisement> list = loopAdvertisementService.selectLoopAdvertisementList(loopAdvertisement);
        return getDataTable(list);
    }

    /**
     * 导出轮播图管理列表
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:export')")
    @Log(title = "轮播图管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, LoopAdvertisement loopAdvertisement)
    {
        List<LoopAdvertisement> list = loopAdvertisementService.selectLoopAdvertisementList(loopAdvertisement);
        ExcelUtil<LoopAdvertisement> util = new ExcelUtil<LoopAdvertisement>(LoopAdvertisement.class);
        util.exportExcel(response, list, "轮播图管理数据");
    }

    /**
     * 获取轮播图管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Integer id)
    {
        return success(loopAdvertisementService.selectLoopAdvertisementById(id));
    }

    /**
     * 新增轮播图管理
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:add')")
    @Log(title = "轮播图管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody LoopAdvertisement loopAdvertisement)
    {
        return toAjax(loopAdvertisementService.insertLoopAdvertisement(loopAdvertisement));
    }

    /**
     * 修改轮播图管理
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:edit')")
    @Log(title = "轮播图管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody LoopAdvertisement loopAdvertisement)
    {
        return toAjax(loopAdvertisementService.updateLoopAdvertisement(loopAdvertisement));
    }

    /**
     * 删除轮播图管理
     */
    @PreAuthorize("@ss.hasPermi('loop:advertisement:remove')")
    @Log(title = "轮播图管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Integer[] ids)
    {
        return toAjax(loopAdvertisementService.deleteLoopAdvertisementByIds(ids));
    }
}
