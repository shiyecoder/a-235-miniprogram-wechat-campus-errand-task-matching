package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.LoopAdvertisement;

import java.util.List;

public interface LoopService {

    List<LoopAdvertisement> getCommonLoopImage();

    List<LoopAdvertisement> getUniversityLoopImage(String university);
}
