Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812282;
	b=AxQBgpH/oNxeX/GQJpq/UQMbbWZB67tJuFPXVhoTiih01ehoiYM9CrJTuTQ9YwbbaskV
	 UP9fv27dIO0td6hyGw783HlWcGe2N8eZ0k+jTbSmZLENnuFIo1fil759TjwAbALsYX00z
	 Hv9F6IBK801Iexx+rFuIATN+AzFH9vcYCxTFzMqlvPcqdNeQX2LSOx1D0WAGvWXofViPV
	 usinm5aEhpwkB5OcTK4BFXjBl7hA564Yzdz/EFCKnob/GqmHNFtfvFWMbN9KN5T2fP1EJ
	 c+pCbyZIGwxdrMtTfJKtn5M7/W4Cd6iuso8lDxt/zTFlearIJb35c0M2O3v2njchPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
	b=KkC3aWZ3ryvGxCkYaxWQmDUZ9682PHboV7mQ8pKqHM1X5XtwnU6laD4yfZqXtw7OlDGF
	 O3lNsdPIu1P3H5yMyDeeOB3C9I0Jav8f03gvmEsYYABnS5/ce0Nszb4g+CGwwr35oDn+R
	 zckI049Zom2nchZ5QhaRCgh1J3/ToZVGOd/FjXl2iat+miMiA7CGZcAwiNsODEXYmcoRG
	 YGIk03JhLipi/TC6ckyDiK0gFRYdOA95GWucg2yAAh/kMbJ+sSOyk9KFCHkCoX3RLamj+
	 JmK8EyYpdnepITy3BFWE3Z5slxYlZRjCLitdGAMIczV9YMOpqh/5AmkSmAh4m/8KthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D47606A685
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 10:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D47606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUIx3665882
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 10:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g8de4ZW1rV3FcprwMhBMrn
	iNSI5suM/fFnWal+z7wzA=; b=HpTGBr0O/+yeMiGKNIdKiDCKV0Ra+GW0ghha44
	hzAlJS/wjUZtv+q8hjZkTijBYox8QVzog8scgODu8qz6gMPATegCzCIeoRTn8PZ2
	IB/CdQGT4mWjHcJdfGjBta/lwC5avLlorLY44j/V17W1eF1CW5V1UjDzi7h5ahCJ
	E9VKy525Iu44L+vYuwINj2G4N6OEnU9wbwajz1/Rr0ujxEavz0/kmnt/XEPJ7mjA
	HAwKdzag0AWE/VCDArx5SeLXVwdPtScR1OoCyCkNMQiOFh0r6F6DyK8mHWILRpTe
	xCijSfbOMJfd8gAvZ31435A1z8PDxRqLDB6cvejd32NGoiXg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa1wr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 10:31:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso743416a91.2
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 02:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812280; x=1797417080; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=kdO8ozIuEK1vrLo7a+M4gElrdZx0XZkYBFz/UkagwrIu4lWyo08chq3F3997EL75+i
         QH4CGgFi0NkG781W4+SjLpPsrwFbQSLl4eY/qlcfuy8IMywWMC4SQSxDtRT2tcuaKoSU
         A3xl5UlKyFxkgfWE+DHND++Qu6dycSjzyLeB5o87qOUjUjoRnusyCpJ7EFcAyeclKBp6
         WmFDDypqv0l0CaSzHiDYmyllX55tk/voB4qe/cLhNtgbBL+EdnydcDrywcrJt7cK0fLo
         uMbTcVQ38MNok17koREv7PgoB3PjqkOOCDA8n58CRu9T/QAsMnFumGmx9z7SiEkhubEB
         KQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812280; x=1797417080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=PCLfjxjGA2FBzRvwA4eS/G275+LnkeBEilrInvJmO1SALShNUabqunyJJHGwQngz6X
         DVELx5tX3PBmApmQAsZB8ndLtR0a5yIzwtNJyp1FeIY2QDyLZ94tsO77qusZK0KaPDbj
         eztYzujGpf598aZJ6/B9ISgCM6y6WhVYQEAuff34xRqLpbFmDp1iiGuzdCCepABl1NO3
         UTl2H/zgrJAOdWdS7+ahJqdPOszkY2NJbzNe0MC+i0odOd4oS8/pFotHMelXwd41+Y89
         b8sYi4J39+wI9TaNbbJdmMEkhWuytwunnU8FRvamSjzdxIYp/3QLHWQxENE2n9/zIlea
         f6GA==
X-Forwarded-Encrypted: i=1; AL+hErGl75N4HHFnZVtxD3eOEWwCTkX12CIg4Nt8XwmKcsYRMmnL7Z95UqZKKFfLSPuhDl3txHqNCx8b+ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/4R3MY8PUgGxAh107iMYb4QQbZvlq9EjgGbswL9dvcCc30o41
	NxIHouxPfwlUBwHcLCspyvA0+OJp3KBUW0YhUMmACNW2q+r7CmJ6slzRkSbEKtwmAmjjG67YIMS
	dLS+6OiG/jBEhiJBY82JRkqMd1HiEOdRyAo19oX22f4o9MWBZR/i/wPmheJZ6seo=
X-Gm-Gg: AZFdTZdnliKnEtvw511mUDOSO5JhN09jivGvLvU7F1WPSyyPmC8DUpaLm6dVFBWPyzx
	KQZrGaZF1VUEg9Pwc/Ny0k5WJqPYsysbNJaU7Vvco0zVIEaJtrQwMVXnO3IXM8meEYUM/1Ay/B+
	E/nyweYYKKEHv4WPXbg76AW/mpIwPT821atgUd2+7fEIQwwk5fEarMHnfkSd1LvExfj/LxtL2eB
	+kNUOFu0upp9FKXpiBJGfKGOSKBTeNeIONPhIlk66Y9kUcm3eqAiyqajkmtZ+j10pJMXF3E/HlS
	nWBr6cnZoAFnDiK8l3n0W66EZd8Qdqmi+RLLXVci/G+jNkQ6ppKFQLye0yHzkOseDEMs3hDo+xS
	E72ptqqQ+NVlzSsLzW4WosFFFoOfQD67HeKInuEbccSuD0gT6nsM4RvJn/omKm4ZMYq0grWGq5W
	XfMDonzP1eug==
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322183a91.12.1796812279746;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322172a91.12.1796812279267;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:18 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] qcom: Silence expected GENI firmware load messages
Date: Wed, 09 Dec 2026 16:01:10 +0530
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAO4tGWsC/5WOQQ6CMBBFr2K6dkjbVKKuvIdhAe0gY6DFDqCGc
 HcLnMDNzLzkZ96fBWMkZHE9zCLiREzBJ9DHg7BN6R8I5BILLXWulDbA1KK3CDXF7l1GhDaUDtL
 lyT8Y3BjThj6GCkHLk8ovF2OdrET62Ees6bPZ7sXOPFZPtMOqWBMN8RDid6szqTW3m7VUf5knB
 QpMlbtaG3muDd4Cc/Yay9aGrsvSEMWyLD+1eM4D/wAAAA==
X-Change-ID: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b
To: Mark Brown <broonie@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1446;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=sNfe3LWr+hOWSseRwWUgg4Yzt7hHI9EuQsFDdvGDsjM=;
 b=yR5ofTxwbi7TSxiriPCB7mac+nJaJyW0xaJTnLImHdOLsXSBmpZX0XCr4AcSWxfcRhL3qjjAk
 f8GrERX1D5/D4orOFEMltqC75CQREQkx8PVW5R1Cg6mOm1GYba2PBwe
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192df8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ILhUbDlmDgnjGUV-vWUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: _RIlVRWNnzjL9qn9VgMA3HmfI-myz0Mb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX4byDd5DMHS4F
 jVF4svcNF2Y2iGrpBccasE5OZX+MTy6QddvDEXLcf7FmmRQa9c4kFfCzN8Taotm/63+kQZyyqF/
 JZqlLyaSQSbfzNRImrMGSo1/orqC1EbRC1l6pSJtE0uvSVKrKW99Xzk66qChaFn7tQI/iMoe3r0
 N/igUrURYJZIzLFPPxfR4YmPjvuML5HpDDgNBjS8Gfi5J2Yv6a9Bc/aiMGUY/LyfaLoi57Kk84S
 kAfFhSysmgUvOJ4rxRp6yypk/h631ZL4nHmgvfqo5ZKUXIisKchMAWtvlwcZgTvxzvQn6UOHe3k
 9qCk2AuEAuQ/RK0LCL2Oog8iBnAd0Ei30OCi4ti6U6EWuxxl4oZZaHGqSnnmLehENey9sIPIbgC
 1gZvQPeYw6W2EsRnG/EqQ2CN3QRw4OL/rI2YLjnXhV8nJez6gSwywZHlPt3OqtCisD1PJ5aGZsn
 0SxbB83TdxhVz7r4h8g==
X-Proofpoint-GUID: _RIlVRWNnzjL9qn9VgMA3HmfI-myz0Mb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX7M9Qm4Ytv5YC
 r6KSbeH7s9EiBLJoaEUg1ID5ZTkGE6Q44CQcbtGRelzfNifrOnNI83n8Wrw516o9yXLS90KrBNf
 xrS2nIQUnFXoCf6Hy0tcxX1Q/q07AFs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1011 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

GENI firmware loading is shared by I2C, SPI, and UART drivers. I2C and
SPI request firmware during probe, while UART can request it during port
startup.

Use dev_err_probe() in the SPI probe path to retain a deferred-probe
reason without repeated normal-level messages. Then use
firmware_request_nowarn() in the shared helper and return -EPROBE_DEFER
directly for absent firmware. This avoids deferred-probe bookkeeping from
the UART startup path, where it is not a real probe.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
Changes in v2:
- Add SPI probe-level deferred-probe diagnostics with dev_err_probe().
- Return -EPROBE_DEFER directly from the shared GENI helper, avoiding
  deferred-probe bookkeeping when UART requests firmware at port startup.
- Link to v1: https://patch.msgid.link/20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com

---
Viken Dadhaniya (2):
      spi: geni-qcom: Use dev_err_probe() for firmware load failures
      soc: qcom: geni-se: Silence firmware load warnings during probe

 drivers/soc/qcom/qcom-geni-se.c | 2 +-
 drivers/spi/spi-geni-qcom.c     | 7 +++----
 2 files changed, 4 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

