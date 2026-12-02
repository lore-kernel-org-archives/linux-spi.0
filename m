Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217160;
	b=ZDHC+whtdcokFQs8mov83n2o0KbtbCEgp8objRSrCNyUa37YkNrxcFPMRc1nZ/v0ONTO
	 AbDjcy6OZqAt1gT0DHn7NT7EwvcMdpXBjg7tXr4nnRauKJ0+KWShM/LPAYB/fheRGNLB4
	 AkuzwQQUhGRycC/N0twe/eGw4EEKHanPU98uSlqtu7WbsOsvyst48LkovIcZzndtT1os4
	 2OM16+m6bwF6ofjSAhPStpMNIJcp0ZcydHIFkQsHJX0u3YKM17ASSjoJQRHWQudOz73G2
	 YNb/XOhwgpyoL5LU1ESrQ97YIpwpTiTIkeBSUyivCqMgSbfCLOdNHebV/2LKSGwb6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
	b=SFLzMs1m4R/rFN619bNnHk5+FJ7lHZNC2Z/MLsL3lGxBp/cRUUXvKWtjOPVWKHXLpkSg
	 XmfYL+qy5ba/pIain6X/pT1h29Q0jy6QNX8Gt0CubHQHzt0D36wlXs3rnpu7eWSaEURcQ
	 tTgvwaohf0hM063/vSnB3x4KooxJ6F41U21eldnpSGGAgEGZoLIJFcA4mYs41tOxP81fU
	 XRGdDXeI0uhcpFPAZZVdmKlfEg6kB0VTtD6N/LKlWHvJSjFd+FW/yKWxvWgd9ccZp+odJ
	 jrRAwGljx5tDs6zgFPV69LiVSrF4PBztVdtDRvjP/+nHBbR9sQCI2q4DACCCtD75zKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBE9606A327
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 13:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBE9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C0GvO018820
	for <linux-spi@vger.kernel.org>; Wed, 2 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4i
	hcDxbE24=; b=EXtJg5RMgo2BQVBiGiS2LXWwjHdRE1T8SrWk+Q8afK01tHXcTK4
	s1LWyCQvPj1oTxdMpwC46nBL2nDm3RISGzrn1iaxnm0vrIcAYPquea6Vls8ykQpm
	2qc+w+JqOoOkPv/bt6DP4J90QS0DMLNTZQh+/wamyoLb6HYd8KTRvwVYiKYS8q8O
	jzc0Pnh2wMAlCTU1fCofH8raTT7/D4g9FMs0g+LGjSA+f5wRHTYKJ88S3MgbRhS7
	p/FGDs+jUOdgRiW+GuTf3SthAZQ5lpY8vPSIgqKAvU4DrNH0aoSryv0w92152CHd
	RMc4k+PBKAm6e0clbuBraIKkRQnIOfWrMuA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bnk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 13:12:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efa9aea3c0so175813675ad.1
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 05:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796217157; x=1796821957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=Ko1RPQlGiV081KI9ZqOZEZf8RUAyE8p0xjF4XQtHkZGvc7KNM3jxriTFseB9RpEtSg
         WDSEnwzMR6b1X166nRNVytbRXAD8qwU0FxKbyaC22nRVzETViYLU2Z2IHSIcbdcKBCio
         99EZyjWDEOhEQB3hZyPd+I+7EEC20e3ZbAYMQ9WNq4KWVwua30yKJe2DPaj+Mp4mw4vH
         eUkPyVVnzweRIfmhrWfqDxJqe0N9MdywURy4JcHmh/U97w6lQaWlQhnYlcc1nddGS+j+
         OLtZwFC3qOQOhUa/0hADwR3jUX2Q2XUoPPfmgpJPWkegy0TWYxBtdhO7PLjD4nUiFWqO
         9Uew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217157; x=1796821957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=UV879Fax6LLghmB0BYfzLb7VOc2tco6AJveaP6YtVbkIPsOZdrMjp5ayisXEFXrhRX
         8Kbkp0vOSRG7IgxUYcpvSUgxrbZoG5YWIxwoEh4A03q52R7L3+9agNPGdN6xTsRYC9IQ
         Gg/reBQJ8RvVb+3EXVDlKK6f+aTbkjfKh5QLb+5RqK/WztRxoiC1/ySxaBzTi8Snl2As
         AXyF83qiPLG1zNRMY0RFtXERHQMlKnM9zCSBZg6eCjoTgMJg1AW9RSFCjegcN8QdID6Z
         ixAwDzO+9cFvT7NyLy2K/qkRkX/RsGO1va/P2pCM5RAIoKPQdwrBONIYd+sB8YEQQ1UQ
         BQKA==
X-Forwarded-Encrypted: i=1; AL+hErGPwHDm7lT/l4pErm3O/xOVXMew9QOTVVHws/mHPzVNb0GtLuHoUtGPAQKd741ejS41P4M5TH7QngM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NHj2p3XMve+rLTVUfIVtRSdsjsQUcKewZjEYO8BJ5GAd9+nTF
	9CF1UJEk2FJmr5t4aHVsXo2i3LU+EsVr/oSkWx4/xSx73Bwk+cCVvHulCuAp6wfI6+sOd3QcuGc
	vrGRh5XwYRu/hMaSGB+vve7p9KLPffKJxr1vtwpA0GTB0sV8655QpbXXF+QeX8D4=
X-Gm-Gg: AZFdTZcZN0QroAZEmFvcE4fprb0L8cQKRh3dmXFCfbw1cftNeeaibVRVEzSevH94FK5
	LvQ6l2Ctd1nfzR2tqCf626Vtq7vKo6EEcltWwnOgAi1ZVNtQlAPYOE+SuYAseSvk5yoVk1oT295
	Faa50FF4Og2Csr5SQLbct38DiUxcS8akwdiLgrq6XjXZzu85Q2D73UyY9ZRdBYWvp7e/hX58p1Z
	a4amYNbwQyb+XUfq13t1PlThz7Mkm3AmMRERGc8VkJfSQ8Q5ZixMPCMrYkJS/SGC2vJSE3UkYAM
	KUbSX8kr5xbbWHNtZ6WrLQtufEVWTcmglwLMi4TBwGWk+r8GsL/0aO4yyOBrqcRGMGVfAhCwBrl
	pqJNe+2n5i5xj5WNgtKtXsVejUOrzmQPJdh1nPjBm2ZrvOMO5dxEXm7udnRHHc4hD8milFDbdvU
	KRzhBgdDuPvM4FWXm6VgkCPwC0UCLM/+8zP6SRwZlv5h85fNWW5ilMFwFn
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204615ad.29.1796217157389;
        Wed, 02 Dec 2026 05:12:37 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204175ad.29.1796217156922;
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0d537a522sm130772695ad.47.2026.12.02.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:42:32 +0530
Message-ID: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfX+YuFpKhjRgpJ
 KkYSktyjEBMg0338L2RJHpFJNZwm41vWdmeoikEPCXMf5svI/WIGsvxMVAsiAx7VeFtYLPX8hqN
 5xtKJoziTc5P6URpqpQHcFbdutsTqrjBRTFoVgQEZ+xhJ+EgjyinQhwvXBCnK4xQSjMqySjWMuc
 jkGgpki9yVuKDUdXPlL1xZ4h6qWBaNGlrJOSLdgdbrGSS4lvLN9qs+LOEWxtFFNxbuCY0iEvBpA
 xcGoc4q59e8Ubv5EsitECD6Q7HskO8WKttgUzr7uQIvAtHc8Ny+fzYJtjy/T5qMhoF5tT6RDQV8
 gyy4x7VlJiPb9zpFuIjq1coYnX9CeRrS4wfEtuljVpOBghelO0GwzG/UHwgRZ6iFcNC4+dXXuB2
 5rPWk5oPpOXqSqKgxDhk0KnV6wRyurlgpNceTKRF0SzvJpE6iExEYoZdv1r2WHT8lLKnxdT3Eay
 Z+rlcCuS+/C0BfAX8gQ==
X-Proofpoint-GUID: OfXq5Hpp6XLcJcdOkjStYHbF7yBLSANg
X-Proofpoint-ORIG-GUID: OfXq5Hpp6XLcJcdOkjStYHbF7yBLSANg
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b101946 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfXwMhrhs7tqbqz
 4s4cEkrvhDnG3b0L+ERP8l2edjASnLj1jjaSbfnSjSE3fpb+yDW2CHPdWqvvFOWZ8ID6Jk7GT2W
 wU6AV/8JouD3y05ZQAUMkAtodd4QMhQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020052

Document QUP GENI SPI controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 33eddb395a0a..e8d476194d20 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8797p-geni-spi
+              - qcom,secaau-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

