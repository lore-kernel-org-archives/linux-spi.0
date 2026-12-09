Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812289;
	b=gUMRi1omduSWw72Q2ZV+/NvffWOJ4qDa1n02AsrNI42CLC2zMvinEExNMQ/qAwBqZUxf
	 S8aLJgYKyKOeLklDqfJc3WnFsVZVxR/bA1zrbP8DhFIiycRp/hinhOw91Unlec+QtjkA/
	 rvFoNrRe5larU4K4+qaCcwz3IBOU7s6FU7TEf5BV/QZZYBliQwPV+RBgdp4PIlmPv1e66
	 vES4DBsktLqCvJConiU017VVmqRbyXCD8GGT9C5xcGhuMWs6vqr4Z/xhAczxQSpCjYBzS
	 b+PLjatCJdHnPHQbTiZu9zNf/8Avm2MeeILDobGe2eZSrmsmL041+urqItvgXXRrOig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CVOSzEMpP9OQ6xtNPZS0dQg1AJZ2zF6HqCOhDjPKiNw=;
	b=zrTfbUxFn16XjSWhHJhklbym1zclIgZ1bS23OsBK/ZACraJXCWZ4TS0sV3tj+r6CNeUq
	 V9YanJG35S3/eLw+pD8ATXO+WX5y34Jbb+fSOQnBa/w0BsgSRg8bHPCVxA6OEyCLC2s/M
	 iqBWT6pLlq22TcN0oh4YnISzj92FAnJSWAAl7xXxUjAWJS9I633BCnY558iKj0L2Y6Jxd
	 3ike19Q629EnFQ4eIe1GLlwOaIk4fc6kVGjZwoeEpZhO2FOSg9Y59yQ/x+lLLAWOcKwcX
	 oUXxfvxumVkdhzyRsxr4QtOfnZvLytcHCPZ4UzL89DN4QUmx4/iAjHJ0VGILextLWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=al3J2aYP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goXf6BPg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C5D606A6A0
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C5D606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=al3J2aYP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goXf6BPg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmEv3088619
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 10:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CVOSzEMpP9OQ6xtNPZS0dQg1AJZ2zF6HqCOhDjPKiNw=; b=al3J2aYP9/sCJXlf
	YH5zmyeIPhvBP+Fwm3i2Ll87Abnebngzp7cz4XvvnK17fmuPvvz5MWuWEPkQwYHB
	IucYw5EqyOtRDTK6Xd2s1xnuKAVNnjMJIvOA6R5HPwhFdWUVgCJsv4/qn46mZIVs
	UIyFF+dvR7ipJdmkaXPEYgkE/BQGLLYj7TvObVT/UjI1EzXY6KZVDLg2wa+Dt9zl
	Pas3dyodjnZj6biRsZrvcUAWV+Ilayjh2f6QPNTYznQbG5EM7CbEzNGon3inhi2R
	C902c8r8Baj56GjeNfn10lNUWtepQ/zaARrXY8qdu0yR3ZKnDUXCZHYPrL5qavke
	aiTZUw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173s0x5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 10:31:27 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e386028a0bso769277b3a.2
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812286; x=1797417086; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVOSzEMpP9OQ6xtNPZS0dQg1AJZ2zF6HqCOhDjPKiNw=;
        b=goXf6BPg7aKMaaQTwOdCoM1L2pJ5+cYv/XX7Qnt6KxEMffPFhZAwx5fbxzxpGZNi6d
         CtFEsn/sejBL8/SIlxM9tziDSr9NtYfWxowizJ1DK9GSkl3NzK3S5MK7lqgbeysY+KLV
         a1tdZ6FqVfqivinsAXoiKfcnmWaMXF8INk07tQ9bCoUGF239gaAQNSiRbEYtIfvaM27+
         kdSxWyUyNExP37qYyi/7raeMRFo/TF7fo3VZGawC8X7UXQ3+NDTQwSACxTJ3jhrWtAY4
         tWr2/15ydcNFCoue7hFX6jwY3hOKZQHBWJcWtiYQr2/mN/5P59dLylJyknd+Z58Ks7qC
         S4iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812286; x=1797417086;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVOSzEMpP9OQ6xtNPZS0dQg1AJZ2zF6HqCOhDjPKiNw=;
        b=t3Exe5A/dmIT6oov3V7qExuhidQMCTOiaKMUIWshjHM1Ab6fX1jSVB/NqmaQeeHHxq
         mVDeHHr8n2bsnoRxxezATC9N98TSBouJr8RACcIhjhPGAeofGtbSbc4xLMkSeSSIQTFo
         F/J4hI2lFExnfkKIopGjPFpH0mM7APi4V9IhMUrMk/v5NRbmH8YUpCTFrZetPI9HN/hP
         GhQGImMtPwNrPOSPkpBKSBo+7X2MqKp0qNUlZdblxMteF0kxU6NOt59gb2evQjsfUQIG
         zI3vhE5hegcdbvaO9Bth9cNYgKvz9iCE8PBL7O/9S14fOplKXM2yp6K4jhxVmtzQifry
         SfUA==
X-Forwarded-Encrypted: i=1; AL+hErFiOIPoj35Q5ABau2Xc0GTtXCykOstgqioPFMGkgxS5scZ94TQsF4OAFt3fOdxkW3L5DV27+jwWYSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BAyzey+LAkRAc0d4j+0qemsDpy5ChezHbgSCrq0BHhxs8p2PI
	trNaJ7plevbBGKig1xzWgHcBjsW3mT9Z60FhcF5ZjhHdOw2IvwR3CVrYRyaL7TpX4Lg2DjfNp+S
	EpypBpIT9dSuU98Zbc0UZZVCWws8gQhjMfEpbs3z/VqvA341LYfgaI6WNkHlGzLY=
X-Gm-Gg: AZFdTZfwNpNjvYaQyWnauxatjWopTNipwqxxHWlUCpGCvSK3knv2ox++Qbkuisj+xPl
	zFCyvAXjlmuyDQT6l77DJhbnpvEOJ9aPWYCUIYhIBG9Aj8swMRRTsxuN4JUNwA5rr8KmdGosnPx
	br/70Db/DaCjMTc0Fac7TL4kNPVfwRnfSEklNiGvnGYYzTP0pq7ln3sS8EHLIYHJb9q1jND8/Up
	13BtZQzIuKunh363z5SDV+XnO0RsthgMTaBJB7e7kyBWZ7MjHJBVaY+1az2KK74HVmIUlmS1FaE
	Xw3IDrtOna9JfepsiRMLdhgSq4SERkNL1E6SgOx6CEaxDbZw7uP9zfO6R+Sd2NZwKGN7R7C6MyD
	8SAny1G+NlLSS23tc9w8sZV2ua6hx8rz9dCFdkqDqKqm7lTxlAxaECNXSbunkhjv4i5xMUjg1IC
	JGA7ZIWFvG3g==
X-Received: by 2002:a05:6a00:98f:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e50029ff81mr2828579b3a.43.1796812286490;
        Wed, 09 Dec 2026 02:31:26 -0800 (PST)
X-Received: by 2002:a05:6a00:98f:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e50029ff81mr2828546b3a.43.1796812286004;
        Wed, 09 Dec 2026 02:31:26 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:25 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:01:12 +0530
Subject: [PATCH v2 2/2] soc: qcom: geni-se: Silence firmware load warnings
 during probe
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
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1160;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=w24rm3NWdbDvloSsFS37qRFaWvK3cSjN87vfW+FGqUA=;
 b=Pn0bOsGwSPCiWbaaax0yRX/kPWHS5E7D56hCiiAn2ElQ88iAd5dsgNxt+jLrs9EkQn7dwM635
 mAAMjy0sTDmCUn2vn56G7o4lzr0mpOde7+WF6KLE4IMF61GueIC+0ST
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-GUID: bq2c6hpTzjb3qIh6DnARsD2YMUJpSQSG
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b192dff cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DFeB5MdX8y178cNWc0QA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX8fCgKaT6BxW5
 QZ0TZqheZIacArRo2zjH3L9hQktPx3RJHvBqIAnhTfU+z2CE/3kuGIiJ7CAOKRWpCW1Pj3XDhGc
 cHYDUA1cDlP+r/D+u/aRqIoH6Io6FLo=
X-Proofpoint-ORIG-GUID: bq2c6hpTzjb3qIh6DnARsD2YMUJpSQSG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX7urZsqZBrxw9
 tmcQn+jHksbm6YB12nwDtzxOwQxAUwgxXLUK3IQSjjuMsBHwfQxUALNlEsdjWWdU1zjGC89BG1y
 3anIkSN49NDdnEp5XJ2ZdnLRFLJUKm95neCqdI4jz7Tm9jMy64+Rr7UsBpJkATdYJwjpnAy8Yws
 qN3sjRIfnRAGVXRy2M5HcnqdKR68yiYzJ+LAhIUmcaBgKAAC03vmavSHj5xNM3qZpcsGmZ5BSZi
 QzC1kfBpQv/KIsEvb6txrEQKgIdd8NOtCOnc5908h/58M/Vf1wFhTz98HV1vqb154N90IeAeGHa
 7f9O3bYxe/nF8IoPZUQpMm7EkpAmfdw9lFXH4rJx5TEGbuQlTt7OPXqXDb0e/SaKBuHkjgY3xiT
 nozr7sXi7/pnDMfrmOKVqpz/trZuzC7mwqeIwRTDFihy3zbY78yIR6Z7SknxBU6n8vwNP9TO5L5
 61h73MraAzZSQym2lyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

GENI serial engines are deferred when their firmware is not yet available.
The firmware loader emits a warning for the expected -ENOENT result on
every probe attempt.

Use firmware_request_nowarn() to suppress those loader warnings. A
missing firmware image still returns -EPROBE_DEFER, allowing probe retry.

Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 65a6c7dfc0e2..6a7bb9807f50 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1635,7 +1635,7 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
 	if (protocol == GENI_SE_UART)
 		mode = GENI_SE_FIFO;
 
-	ret = request_firmware(&fw, fw_name, se->dev);
+	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
 	if (ret) {
 		if (ret == -ENOENT)
 			return -EPROBE_DEFER;

-- 
2.34.1

