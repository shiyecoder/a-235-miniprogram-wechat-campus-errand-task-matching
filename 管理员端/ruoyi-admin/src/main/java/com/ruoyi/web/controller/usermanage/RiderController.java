package com.ruoyi.web.controller.usermanage;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.usermanage.domain.Rider;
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
//import com.ruoyi.usermanage.domain.Rider;
import com.ruoyi.usermanage.service.IRiderService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 骑手信息Controller
 *
 * @author atzxc
 * @date 2024-04-13
 */
@RestController
@RequestMapping("/usermanage/rider")
public class RiderController extends BaseController
{
    @Autowired
    private IRiderService riderService;

    /**
     * 查询骑手信息列表
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:list')")
    @GetMapping("/list")
    public TableDataInfo list(Rider rider)
    {
        startPage();
        List<Rider> list = riderService.selectRiderList(rider);
        return getDataTable(list);
    }

    /**
     * 导出骑手信息列表
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:export')")
    @Log(title = "骑手信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Rider rider)
    {
        List<Rider> list = riderService.selectRiderList(rider);
        ExcelUtil<Rider> util = new ExcelUtil<Rider>(Rider.class);
        util.exportExcel(response, list, "骑手信息数据");
    }

    /**
     * 获取骑手信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:query')")
    @GetMapping(value = "/{riderId}")
    public AjaxResult getInfo(@PathVariable("riderId") Long riderId)
    {
        return success(riderService.selectRiderByRiderId(riderId));
    }

    /**
     * 新增骑手信息
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:add')")
    @Log(title = "骑手信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Rider rider)
    {
        return toAjax(riderService.insertRider(rider));
    }

    /**
     * 修改骑手信息
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:edit')")
    @Log(title = "骑手信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Rider rider)
    {
        return toAjax(riderService.updateRider(rider));
    }

    /**
     * 删除骑手信息
     */
    @PreAuthorize("@ss.hasPermi('usermanage:rider:remove')")
    @Log(title = "骑手信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{riderIds}")
    public AjaxResult remove(@PathVariable Long riderIds)
    {
        return toAjax(riderService.deleteRiderByRiderId(riderIds));
    }
//    @PreAuthorize("@ss.hasPermi('usermanage:rider:remove')")
//    @Log(title = "骑手信息", businessType = BusinessType.DELETE)
//	@DeleteMapping("/{riderIds}")
//    public AjaxResult remove(@PathVariable Long[] riderIds)
//    {
//        return toAjax(riderService.deleteRiderByRiderIds(riderIds));
//    }




}
