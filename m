Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011127;
	b=H3PNn70X/CfX87MdSKih3uxdNec3NunBnTPw8r8VEp/iC2v2Dh43leIMhldLGXFeXTcu
	 TlMlh/iZvLWlQfjFrD7l7znOXEdnSEnHoTBB7H6KWQZLVPa5y0j4o7Z/p8NTS1bb3a3ux
	 rmyycEI0tVDwwJWMusRpLdVOuxhTvPpWDZ7krLhdCM+bVeDFzM4W+VubueThG4BVQxTdo
	 c7bK1iUyQ2iWqO36KwFe2R6k7mUqxeN7I+a18kn/+rlwNOjQVlw2rjC3aBex//mkVdPA4
	 HMOSnJyKFTCBSRXKIb+t8JUuFMBp91DxehKrZG/DTw0BvXi/rMQ0KGAJV9O8fkrlK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
	b=VL618dek0flVr1oEKsOYoo6s1cFUwvkeLVQN518R47Dj8sveNt9rRAvTTbjj+SeDGSFc
	 RFBGwWHaZZ7ddusyqlt7IBNxRaV3MajCbSWiiw38up9yLFgL0Lqwb7i552IZaw4h4PGU0
	 M1zydqmXFoQ993WZCm7vv8H6hTPxk0Lcaa6SL5wV4kgJDgx6wMP5DvJLCBCLC/11vm2CS
	 LJAGrs2E2E9unPFfZhzKyI4dqGNW6ZxC5eXteASAmMPhbggzqyv3fQqSO4y4gZzDWZYs5
	 HZf4GsciX7UMSoD0RL5P6WxHZ5t3YGQLC2Nk05mG/qciqNbF+fuxAYKPcjSqagKYBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooDWwqyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYez+yQt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B25606A327
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooDWwqyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYez+yQt
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuhaZ418582
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=; b=ooDWwqyC5zh2ox0d
	PsZWhcDyxCzDMyqUaTJJZlEz4/VQJWMbBlfpByo+l6aro0ehN4xJ4gIrUtiMtvmw
	iErNsuTQq5w0ic9zNg1wDDCFfbs9Xy6uO5x266VbwT3jPp5AgfWKAnH1aJFNIfeG
	OrOG46bx6ZtVSGCHbwk16sll1X5QqFlgAOBBz0Dvwp+ks6uUk+QfiVIvSsUkCb7p
	WVUbxPVegSZaLjYdQZDLYUA/0s3mZAQzhV93bijib7qYZ69j3VfTc9MHw5DFfqjx
	JiE0ZeAw4JXgEC5/lQOtVScU+7VO05z4aqUTAUXURxeOUNmv18EBRsJ+2hRgvnJx
	IiwozA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdcht8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1223818b3a.0
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 09:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011125; x=1797615925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=dYez+yQtGMxp6jsW7sNNeB/ZnYN4weTz068WiUHSLzrd34n7zu7xYZXXFp07EqAxcu
         sgB/wahx/2j2vZiJptQ8n7WwOkvIlX/6PEjh6IEXudAkoJW/sGl/68rVyNFuq5bO3eDu
         RNfIbEWACRoKbVAdVIkiU651+GZNyciPLheVRlg5CKV0g5DwAri7bjeVprN7KrJrdFFL
         vr/vSzH/IM0BwG7zion0MhtLn2/Ny0Yl93Xr/3aKBiAd+QdH6CDa5zCghAOXLS1AmmWo
         cIfcnDoT2llEH6JCTBJl2A3TUmC4QxuXgfHGnvWHZ19QpZ+ekkIh1tqy/sUuoZDJQADB
         opbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011125; x=1797615925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=dpdlG3cbCeL4dotxLEDQgeUd5nutIUi+JJcJ0ODqZoUaPc68v78kgImb0YF1qBDdte
         9voeOB3zSmwP0Op95eFojig0IeR14FeQh5i80PPkPY2gdG9iMdZOvl/y1fb2H5E4ba1Y
         QKpV6uae3j3N5mIKf7N5eNdOxMi/vxegl6OQSs6WxKcRy5vc6YyjKS7vmJs2b0iPs2M0
         7A9FutGanbzA1HjgsSTRLXkls7ipJUMaspmFqjh7xbn64XVUafB9S0+teoQxPg6fEGu2
         9o9ytgYTEXDMWH1KLRTULPyYkdvkpz2zPxkZ4gCn/90apdtJioKQES1z+JsBYedLJ9+Y
         4bbA==
X-Forwarded-Encrypted: i=1; AL+hErHIUKdU1SMHQeB7X7wgStCCKAXgdcTrDx3tmgc7Tmi6ti2qhisgWCCJvVa5/pjH1YaXbGh7AXiQses=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlKkgRaJ48MR3kW/BQBGFhGQhZ+zbPpgFuJB9IM7Pn6p4zS9Ve
	mZoaHSANwLMjhjuUBO/B2q3Y2vcQjuCEXeZNULM+YsBZ+Hbwc1OlhM232gB0yEOLnND8ZV35K5M
	dlseY/z2EundrG0mV4zygKIOcph4MLcAfHY5qjZjPRjqNcx2Q1lnueVzocXiAIbxi1L+Gs7E=
X-Gm-Gg: AZFdTZczpn8dcJXHdhS+FPug7gjX1pV0Y+qme5XfkTVLqqrTMF7XscbdyuKmf1Cejct
	F/7xTG0Ua+Facrs31zWKPDapmRthtJNuqfeR2Bo1dOMMFPdh3hw9qCDlsS+deCn3dICZkaaGFyY
	mOmUcYqpaHhfwuIVjEfjlFV0hdPp84y6ESFlLcfODmBMldmW+yheQWJWqhWC923PfckgTHErYHi
	YJ2Bv5bdVySKRAa1eJazrWWN+s1470N/8oDGCzngEMCW1hokoNcev8l4n5uG/oYNrTSE41nodz2
	u7D4PsSzq6K0REV1ZTyR/i+LM0ZaAu6BKPKiVHtet/lWSej3lynWYK9tcEdXciatudPTVtyX7Y/
	K8+SegnbQvU8DaEtyW8nZEor38KCZNadPrgmpSBs+qNdDT/915QxwMe+JFSGSbDzIe3/AwRIHtY
	0Yd/Q2OGw=
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292667b3a.6.1797011124778;
        Fri, 11 Dec 2026 09:45:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292617b3a.6.1797011123968;
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:35 +0530
Subject: [PATCH v4 7/8] i2c: qcom-geni: Use common GENI resource
 initialization helper
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-7-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3039;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=6ZBFUNlWgzCa63TL8+zeT8z4TeFv8X1mTsmZiE6WDnc=;
 b=GQPjTsVTIVv7zP1wRecP/UWndDwUSdssfgv0yCnaysxGtmH3kgAAuCSqOqmE4glDOhuORQRhd
 vJAYI+jOOhKCtiG3I6NRFhqaRPVqD51HtyIWOEmB0XtgS7lCKfBJDdp
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: nim_wMRL-c2RNwPHPjU56tbIMSTMBoF_
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c36b5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FF1tyFs_GJ8PAB6o4BcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: nim_wMRL-c2RNwPHPjU56tbIMSTMBoF_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX+gmuV5YWqsgI
 F0ybH9HP1R8MrvoDDTjnwPFiBCEhCGHyIG69Nb/3/Lf0SLhVabQs334lZ/r48lD58UCykmH0BBe
 i22NCjxVPGcfguBCEy1qEW9zECLUJztN60XOoGO+QIn5oQsIr7cyJ/yDk3Ji4ip/Ez+YkSdP3Ju
 0eINe0OGPin+7GtbyY6wlKnTSdwKjfLkhSs/vptzDXt7fJj17kJBuV4bcPskgwidKu+UoAC7PnL
 sKkOjKQuJo1hdOB2usnokk+c+/C7V4n5iyS3EQbSuubfimkko12Pox3xJZ6EmgJ6PB24LPGDVqD
 R9NUJYp5P3Id5hLA8As1VXJlvVAII4gJ65bG+eEqW7433N7+inqX5LgVFIEOOsNyg+rhckwWVC7
 W5S2HO332KPsrf2peJPrf/ZwTShKyDr25Bh/jsjEU417ifxyOL0tDu4KXMryxG1OXjBUN3Fu/8Y
 lD9ZyjF2KISzaGnIoZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXwvzB534QKury
 WPLJZr2OOuKMxy170PID3HI8ncEjeILum3WrEkg2NB5vQHPUqN04ceRnXbabgP+DRni909/kRF5
 a703Fi27GW6DzH2TrANgDHyoKpgB6GE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

The driver implements a custom resources_init() callback for clock
frequency validation and bandwidth vote programming. Neither operation is
required for resource initialization itself.

Move clock frequency validation to probe and program the ICC bandwidth vote
from qcom_geni_i2c_conf(), where the bus frequency is configured. This
allows the driver to use geni_se_resources_init() directly and removes the
I2C-specific resource initialization wrapper.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index e678507438ef..63a97fac757c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -275,7 +275,9 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	trace_geni_i2c_bus_setup(gi2c->se.dev, gi2c->clk_freq_out,
 				 itr->clk_div, itr->t_high_cnt,
 				 itr->t_low_cnt, itr->t_cycle_cnt);
-	return 0;
+
+	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
+				  Bps_to_icc(gi2c->clk_freq_out));
 }
 
 static void geni_i2c_err_misc(struct geni_i2c_dev *gi2c)
@@ -1171,22 +1173,6 @@ static int geni_i2c_init(struct geni_i2c_dev *gi2c)
 	return ret;
 }
 
-static int geni_i2c_resources_init(struct geni_se *se)
-{
-	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
-	int ret;
-
-	ret = geni_se_resources_init(&gi2c->se);
-	if (ret)
-		return ret;
-
-	ret = geni_i2c_clk_map_idx(gi2c);
-	if (ret)
-		return ret;
-
-	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
-				  Bps_to_icc(gi2c->clk_freq_out));
-}
 
 static int geni_i2c_probe(struct platform_device *pdev)
 {
@@ -1255,6 +1241,11 @@ static int geni_i2c_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
+	ret = geni_i2c_clk_map_idx(gi2c);
+	if (ret)
+		return dev_err_probe(gi2c->se.dev, ret, "Invalid clk frequency %d Hz\n",
+				     gi2c->clk_freq_out);
+
 	ret = i2c_add_adapter(&gi2c->adap);
 	if (ret) {
 		release_gpi_dma(gi2c);
@@ -1357,7 +1348,7 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 };
 
 static const struct geni_i2c_desc geni_i2c = {
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
@@ -1366,7 +1357,7 @@ static const struct geni_i2c_desc geni_i2c = {
 static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,

-- 
2.34.1

