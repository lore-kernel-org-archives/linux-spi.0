Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407327;
	b=F11o7FqSK0YWI+6mEMiOGARVonIL4mNhrtLqU4Sq52ZyuLJJ8/cNToqSGGDwRJ5jzWmj
	 BeK2BqKEucaAKhOT39G1zTwqKun8NFVXLCxjvZjbX7lf1HCJApMPiNrDx1edZKZm8+6OG
	 oqgn7/yQHLOoAvpfO/fonMOX6cgt7Ss8G8Dua8wdoLBpjEadCkuFlngP3FL64g8dkT1fZ
	 PrpINemoeEywnklh+FaRQw34AKzFFN4VZDCDaz3XVqCLd7ZIhQ7iK52jcpn1+uJWaQbHn
	 Cwk972hSq7GPpzgOX8WpBlefe6TmiLvxZQFDG3RAoDxMezesPnbnxqds6GC9nTMsOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
	b=GDS+MO0QVyhGIZWh6MmafJKbt8eFnrFIWO4+0YUbVEZpO8TfwW+X+pu6Zh8QT9VW0SrY
	 4dIn1XjXt4nMa+WVGyqQArRG5efGFUJEXZCa+80XiBLuVM8POq6IP+zid/bRq8SZgsjeg
	 2rHwEmP8jn5LurHkIh1D48NmWy6T5WsYGJ6dIVG371WUyj5z1NJUhgSLwpH3jPE2zBtUp
	 BY/2o7ypPJp8J+mDI9yEP9XfJqweyy81W8SzQOIuMam4j3ZNvkBfygUX+AtD9OV0NpY+N
	 F56xXD1wtqT2ECZ3Ln6/EBz3SwoR5I4/zHILEtrL6Ggi3P7OxfYA7MiBdyHdSjzqxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24448606A31D
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24448606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bBLn056167
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJ
	XL8MFEsc=; b=TW55Kpx37hEEMBz2M94FaU261AMXq7Tj5mMsCf6D4WqgAgkFkGs
	NyoK+AeHsHUZBglMrSgJah57e+ybgOOa2MQvzZhrj16gO0vqyFfUe3SfBSUZI6+7
	mbOeJ0fDZqx6bhwYa9SDyk7VP8sZMHai08tgYUnJ8XqqVxvaIQ1b/1mUIzXVG8Uz
	dlKkrRswf2XxW9ibChsM6jPAPjOy36nsxfhzad7jMKxr9th6ABvn4aYCf89r+c9s
	TJNYnPMzukqcPDdFkmAnbQJfFyBxQ2l8lMGhtp8gHzefAnTD0vywyUkU2zOeZBsS
	Ci5TTDv3n6uy6lQJfBElD8W3yJZs/0d6saQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5ae59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f479e8ccd3so4164965ad.0
        for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 23:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407325; x=1798012125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=TtXdyd6Qqj6dpoCIj9MLG58PIx45N9MpjDvi+Oi75EunUAfhZYUwIkrml0Q4LhzNy1
         xqWZpBhA6kfrvou/AZOiAxlCnw7ztI/DWlWL8ODzkslSEUvX7kdC2q8CLsOdaur17Hkw
         XGL6OWRK43YmN48tyShWRZa+fj9S69CKoiJD1UUOFqys6lusqJtsJlGXmxs+ZY3Y5DkR
         pMJMLLCE6QFUR3Np10soe81j5OKxOtsLdDSrm8lhh2T0+GphpT+AUaQ1JFc5C6J1BAAb
         pG17rmsRLl2fvoTLo9DI/R8X7/OSx76d5uZWj1fXW1FhxlR6lVSIW0UmZ+Nk+RhFqNw0
         0dKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407325; x=1798012125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=ayKUQB1wUMOkWIJq0zRuEo243XYziQ7AhDTakqoEEeX1wvSMulTwWHPx0GTnQfCcbx
         FW7ymxpTBGlIa5UA+5RzR6cxjZQ1sKGzvFc90tjsC0I7XjRFLtJq7mzHajnzi5ynbTmT
         s/WBcYKXiXYEhkMrybbcBRskuUxoNHB174473Nl6IWEpMM0oNcbydMvgrf3fCF9VhR7c
         nTAk7jWo+MxzFssruI05lUqlurOszRD/inD0MtYxYImoohdt0NPNSXwbw8p4tftPw98a
         AXINUV4/rQ+IZmZObFGoEBar6MQju3bPA0WXFyuuPZUjsZnB+yelEXJ0YzuvuhvBTibZ
         BZpA==
X-Forwarded-Encrypted: i=1; AL+hErEujSt/yR8Kr0Q5SNxITusLykOyb6zFN6WDD0Ddphm3aulhYB+Kwlt1yH0oOakqHHNW77Nq5H1ev5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH68pYU/Jsh/D+VRCXav3/bNuRzcZXWf9t8H8IELo4agSQcTsEL
	F+aYxAmRYJGcqybOyynsj7Fk8fYlj8EdSh22WwumMm9dkSkr2bgMAUuuniAR75Jvytc5vDJ2xnJ
	uHmirW31ZuxkkcYTppzhkBjM+nUPsuph97wiKwvzCNwv/eIafRUz5PF1ymPVw6sA=
X-Gm-Gg: AZFdTZc2vGjvZsE1+kszfd4J72A2fKtzMzwaDgea1lAMNi6RE3zAKHpgXJqdd7w6Xxn
	VJArFlbM7XnbrZfPIHEC39aAylsP6xz6yTLHueVhqAdZPCZExQvQl7Ov9Dd5y6+GATAbq2xagAU
	jTSZoSwcgO93X8g377bvffPw/h71TJD7IIp/crs62H3DGvoRavQq6f1tM6DkmcyCsdKu4XDbmFK
	ttRENzEO+ShunvK/roRcsmg+i9YDrY0OXC1qoozzl/ZnWIfYBMNArQlyUBT0ZlsmhmTdHTdlqZv
	OlAQRh3c+mO8OZnu69lzM3azV9AR0r3zP6EaQ0rQHRzPDvACx4Qx60HeEFMj/aCtAXGpHVZ1AZO
	Bpnqso5MSHiIDgdorTHPw8LVHnM1TK5DhQHSDcpvXvgr4R3bEi7kdGXjF40HTEwN5cSEIJa394k
	0x7f1RwuyVJL4lwwuyFy/yZZJiE8JVW2xf4hYc4A0SR/wE8uJyXvACCsfAtsky/Sk7tqUo8Msaa
	WPS
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30417125ad.0.1797407325466;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30416945ad.0.1797407325012;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm39497245ad.13.2026.12.15.23.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:44 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:37 +0530
Message-Id: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX90NTxaiicaYU
 3cPiyAnYbRYmXGxrl0CwmRGfe21VSWRc6acC6zB2BDWEzrZ7jew2YzxiOuxm792CF2SP1iVsFF2
 hjNZcYAhSqMAbNfo1OjFo9L9qQh8wjU=
X-Proofpoint-GUID: fDdgMA6x5UKZZnc1dhmEzD1nbmfuvahR
X-Proofpoint-ORIG-GUID: fDdgMA6x5UKZZnc1dhmEzD1nbmfuvahR
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22425e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0XDxLRmIor06
 w9rhTH5DBNj+wCuDjDIzkHgKGn7a6yvhlv5I2DveMjW7FKK8VJsB9ljsLMBw/nhc42LoAWI9XgG
 IZPPXlTwVcqGds3v2hA14dxZBnt2YkknuxaajVIgrDil4/9nsc1FaSA2BKiA7XNDnHwR8l3syiK
 VaTEO4amBWp0GJIN/XlDhhG6/2EPxeDd9OrC9f/rNMnE/P88WE8DC0sADBLoo07kQa8tr3EgQEO
 TclLkJdv9iH833xj0lbgklHAdiuDATlGmlLeHVO+SEATCjIFQ9U2uUJa5wZXeHcaTy7GJcvt7hO
 FjFSJoV8wtTIxKjzF4YDbqN5mzFLNElUX86mTHx+0u4fwQxm5G6uDZEhpqNh6QjCEmj9PM68AfT
 fbib8EcYf6IoKJnaj0WbMCT9TIfxN5y4SnpMEVVlbFvcT9aXks0NFC4tjMzA0gY+puTQcNExJbR
 48D9r0g58AGFoTQ5Vpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document SA7255P QUP GENI SPI controller, which is compatible with
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index af9ac24debe4..9a5b95bd4ebc 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-spi
       - items:
           - enum:
+              - qcom,sa7255p-geni-spi
               - qcom,sa8787p-geni-spi
               - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

