Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812286;
	b=K3vOQ1ctgwPS55BqBL57MPPzoa5WQJg2ysoSVyHWJ5bSueyZ/0UH3BcyIK1lr540KJCB
	 yngcfZTcyGQAq5iJ88DY6x968QCwhCBm8js22cCZpEGNxgmoiM19lvUpp/MrjGuwPAv0t
	 TOBMG9azh8HiJ+12IwFPn9ckYEJ8eDNFUkl2I7PCfuJwA1Kur9BM5JeSJ/gt2apln8B3C
	 gdoivcoMmk7TsNkesDTpWGg80vfwazDWQ6PVsaXuXDuHfL5fYvvQbuaiSozhSfTlSNLdj
	 llBLFSv1kG3tBy7HIONCKcm2uZ3PkDiiqqn6Vg0YfhP3yCNg2TfEOuMuadA5ISKIs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
	b=xelcouUffi4URKWEqAZ/bBlcGV49EpilcdzCr0pRyUpPGmdbNXmoLp0cvIq0+F8tfpJY
	 flSVhqa3gwizUbJgl4dfTVoCphPs7cKxCd1vpMwBdDXu41xKN9jAsT19yWMzNZHY4FNCm
	 3I/TYLwmZR5fIvbukn6L6bA/5pJRVrVYLkFWqOgZpu+8gjp2fHIQDH9KFzjQ/n5ItSKvi
	 kw0e6L0XCstsxYtUr3chYFC3ZtrfCkfjpKSueKUrNeJLbFt2MLF9uVjwdCGTpOeP9ukLh
	 Z0xrEvA+rLWAiftgHxERRUWDkUWzJGX6GGELFjXNip61ekm+JRlaGPW8TkBgj7ervqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdPkf587;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnbCu8Av;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEAC606A68A
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 10:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEAC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdPkf587;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnbCu8Av
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkmL960510
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 10:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=; b=BdPkf587aTLHKYWP
	fEJCHuw63Q/pa5cHlUw/Ihe1mN90UPLJXTgjwGYZa60SqiGkGhOcgevsjSwwPVZq
	8JE5NuT+Dypz6DUh54n7Zvf9fDBuMGe5/MipHPEoZssO5Gn/OWA+NXgDYTtwV88Z
	t7hRQxVORX7bftQsMpWSvQCjphluVLUuuOmhfiIXbhPRBcTmicXvYFAEqX/jtXi+
	KpQ5FRabMp8caq73h1rBW0gNjmLlautbFz4vytqIPXfBcxx4SgjsK1DBhihNuW7Q
	BB9HO7W2JM0Nq8FEGGHUWW5HLezWPCzfr3LHQj88W1j466pnHXxyHZm6ThW9k43H
	VsIzZQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2wqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 10:31:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so794426a91.3
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 02:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812283; x=1797417083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
        b=FnbCu8AvVwsV6uDTW8Vzbka/4B/2wW9Eii/5+phE5VTZAaRYtDvvphNRwCERSQS3+X
         pOxnT/iVZnXnPaKI5hAsixgPnqRGyhV/yDSfmXsLMu05YYt2o8rLZA/BkaeR7tTzSUrG
         8JHGPI1EWpeocxdeBriFiifzRDdbcB2j+CvHZHcFJzdnsrsKydmc+sGX38VFluuLZb1x
         ZYjSOoRMK9BxKByt7zlaRz4AkukICtoYaIP+ylnVnBu7LjR3H1Af9ARhcL73D9qYMYRD
         9jQK3osEjODPEHflOeFWbomuMFjc/yduBesqdyI2YxS9JdL2/98e98Rpk3WISCf4RmSQ
         FUKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812283; x=1797417083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTUAfp30W4fAutHC4CZRvXzXGqEGBoh4UERd/OBstT0=;
        b=KNwT/R9oAqOh6Knflo6slDNugRJfk5DuvrwZmdarhL4RTSURXIQywp0+lidjxtRF1e
         hKoJAK7LshMx7PVK7qC5GSxyhV0KOvBUMFQS8j5+Xp56LzbhfoGnG4u7yiQ3/xcH3FsC
         Yzl1M5L7c06L4nJZgOdCdyt7+7lsD64J409dWYaGFLb4ralb72EKKrEmvcKQXQqM+QZm
         CcshfKXwA7FlyU4nFpVTw1TjVVawvRO39keCckC00cj2lWs880Ll5EhvUbS1CeXZWEMc
         wGc3/W65c++HYK2gRobJ5A3KNhVlj1ZxWK+9e7lYTsG7mz374j5dSZvNTnyf+6sp9bxp
         xYAQ==
X-Forwarded-Encrypted: i=1; AL+hErGGh0azMy4sSpLaYknX11MixHglo0njf2FLCUwYSlNIcAMMDIiqxoqOXksTcFLqgeYIZEBSiVYTp2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3E3ozGoV1cqVXfz/SykIsiwgCTo0l1IEk95/aKUF8bWrjjfpl
	8f9ddH3g6XyrXJeuUoSDzRWlSVTF37VfHYuR5SS9CcFdKxIY8rZI5X/MZdNbe2L0Cas4WREiFxa
	TNeF4+Tftf/19TMhaHwdBJAPdErtPXx/v5mtMe0PB3ZArKzAK9GXRbNjKqySSbfQ=
X-Gm-Gg: AZFdTZdzMXyfKK5QBhMmphZ+tKzEJc3jw+oCgC/QVtAZXBiuY5WjyZhs7KSvCagdaGw
	qtQv7L+cBgiGCRpP6S/CKf/Z85P0HHz45s50r44UbdF0Kzfhev6uUpFZK/K7P4BbOMRpQXuiK4M
	CJeP7hYkIohwLGBAefzY6pmMwJQ2amhnV/qYTAinnhv2qj62ojBebp92/DdAt4TU+DGZmduOvzA
	0yMCzLlXgvMsR/tGtym8vKneJMB71D8WjV1dDYb+IQFHn8lgY6GFHAJIQ6amvYzpHWw3DjMp7Eg
	pE9PO/8jHzNUlwWWXD5DNb9cWEfgvJj8q6v6JPhnffhkmRfCaaOb7Vquh1jxUAtbO/3nvTntZlc
	iA+ewKMRnLoE8nf7SBlkrJ5a8a/KzdZI48PRzfEBadqSFzPwuY1rbfhomMj725loiDl7fwIOjCu
	T6qcLEJ7Ry+A==
X-Received: by 2002:a17:90b:4d02:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b86f397b42mr2553210a91.19.1796812283144;
        Wed, 09 Dec 2026 02:31:23 -0800 (PST)
X-Received: by 2002:a17:90b:4d02:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b86f397b42mr2553190a91.19.1796812282636;
        Wed, 09 Dec 2026 02:31:22 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:22 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:01:11 +0530
Subject: [PATCH v2 1/2] spi: geni-qcom: Use dev_err_probe() for firmware
 load failures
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
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1272;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=IBj6j7Lu1xwmORUP7TC//rkPO9O513P1HL9EFpfEQfI=;
 b=ccmKv1L/PdXm1ICPFDJlU7Vq9SLc1C1+yo981H9wBcoQRd63nkEmctFkVirJs6jRJVlEk1UgE
 ZwvB0w3kfSAAvaa7IBa+OkdIGPyCwHXt0U1cPk8U0E/+QUg9BvIs3a+
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0c81e8vXIbLd
 PKZyCgSRcZlJTgJlDvwabyiZbcE8vTVQh4cQy6LHOQO1ONTAQo5MRlXiGQJ8ootpi6tHejm07gg
 fw8w0zjHzldln4c5fU4z70fHZCngR+HLfBzZYUSi7sHpOQ9qR2Qq5BNpx61U4pdrb+uBqky+eyV
 l6G7WefW6Na696n259RiHwXE9z2zkxCFLVSAMmRyJrEU5wkiPeIADolT6bJX9iP78D2yXtkC1km
 M9PzFAyNAuWqhy64etqsZVjd9SSaQ85BKsaPIKDCY4D8z5brR3RQVXxohGX1HYI8/I6oibOxfXM
 7wZd98rryUJsbeCuYn+JWJ24W5wTAS+eUcbnJpxAeYJfxU5p948eGhW5xejBRcRqJbQxXUN/tJq
 VOgfsDYEpVn79et6WChTziPwE75CEgsgv9wWOj0SmpQm9uocARcDL7KRDdi3ODKuVoiZ5+Wo38B
 XBX1C3JvEC2Pk0gj9qQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX78xz3iKUPSXi
 Q9k4u1eIdtbudOwD31vHc7hZ/xdIZ4WhC4goGNcXDVPRcpYiO3/fezL15tmHoEg+R1Je9gUTqJ+
 OMobpa/Xh2Mrc9Qk3it9N2q0+k7AweY=
X-Proofpoint-GUID: 6S8YmCLZQfHLxKJNwSf-rJqMNkm6FfiD
X-Proofpoint-ORIG-GUID: 6S8YmCLZQfHLxKJNwSf-rJqMNkm6FfiD
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b192dfc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ap55yCrPrhzqs2zhUgkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

SPI probe defers while GENI firmware is unavailable. Each retry emits
the normal-level "spi master firmware load failed" message.

Use dev_err_probe() for the error path. It records the deferred-probe
reason while logging -EPROBE_DEFER only at debug level.

Fixes: 99cf351ee1c4 ("spi: geni-qcom: Load spi qup Firmware from linux side")
Cc: stable@vger.kernel.org
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/spi/spi-geni-qcom.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6dcaa31b3304..5bf3461ad313 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -640,10 +640,9 @@ static int spi_geni_init(struct spi_geni_master *mas)
 		spi_slv_setup(mas);
 	} else if (proto == GENI_SE_INVALID_PROTO) {
 		ret = geni_load_se_firmware(se, GENI_SE_SPI);
-		if (ret) {
-			dev_err(mas->dev, "spi master firmware load failed ret: %d\n", ret);
-			return ret;
-		}
+		if (ret)
+			return dev_err_probe(mas->dev, ret,
+					     "spi master firmware load failed ret: %d\n", ret);
 	} else if (proto != GENI_SE_SPI) {
 		dev_err(mas->dev, "Invalid proto %d\n", proto);
 		return -EINVAL;

-- 
2.34.1

