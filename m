Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612740;
	b=Uk0xQ05torSJ9NAqrNXgEhYedXtVQRBhqNreM375ANi5gQaswzk3M5Y8ini+DInQRK/D
	 7kSzgUi56JmT6sBmtVvNFoEg0HAPTn4BfNJL0MRAa7nn+a+I9KR/349oEOYqMT08Ijyix
	 mgugZpK5f71f6MOFI2tLVnhmYR9blnlQDOyfSeFpbzOrWJmjbICMPLwfIgYssMhlAtjbW
	 r2K5dGPbAuorjThyytRkMDuAtVH8FEzKgCykDz0HQj2wUYqgn1sBrhcEhYfdsWz+PCYsd
	 t+TLSnSbS+3j9aJuL9bYoLGd1uYoqeyFvZiI+Behjck1U77Rg0E7UlaN6nBbXD9kuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QwPdTeNlipOlgoZ4WnS9kSq1IngUbjloasuHjxlNyJM=;
	b=bHbirQCpF/MF6PnVNp1H9vBJA0i/y8xyYj5gj5FbUq2/3o31kxlZpGICRWzLHJ8+Cv/k
	 0jt4E7X4XRj732/y0JcM/DBpo1kuEPs3mrWKxT2G/5PWElJmLNKKZIjbhpUsH5mnD6AJn
	 Snt4PIKDT6adLtDRYttPVyfL09nXIJqBmJjJ2nSXxlWNdLmmL/fMOvMwpZLy9fOSr2jcP
	 SpzFtnZ10hfbU0fi554fuVo4ysZ1Q8jELfUtzfK68A2Ee/PjO1LLg9zhVG9WpebXN/V+3
	 Tqyl1RzmJfcPhX+jkqGgvf61dBPTSHD3tH26SLlUJMMPkz7GZS/CVuqAM8Bb0jsLbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2QoxUY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dC+I1xdV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E420606A31F
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 03:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E420606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2QoxUY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dC+I1xdV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706elv2055302
	for <linux-spi@vger.kernel.org>; Mon, 7 Dec 2026 03:05:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QwPdTeNlipOlgoZ4WnS9kS
	q1IngUbjloasuHjxlNyJM=; b=j2QoxUY2zix7xgN2k4sjNwlA3Fg/yfMU+bdQYW
	+X7nSonWegI05mQqNdIJhee3oXWtJZUWWYBo7YLci6knjnitOGZtYT4fYCiXpg+I
	SY+tOVcJfJZOrFHeaz/YBSCpO5oEHHGVhR1AVJLPUSXyLeL2A937XgEQUhHaYXcF
	gPAK5yeBtiCfDLl5IcWVEBGp92xbGv3AUvdxVJJ2uwklaCmOOV2USgMMau8zt4mZ
	t8z+cZGONoaSwtmUX8Sa3QG/XUP4YYV5eR+gfcVCvBObQm+sE6JR8XYUnnBDbfHC
	+10n9qJNX+q8fKgC2OfHKSrDsJXVxbFC4E38ZqT/YyyyJMdg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc58et-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 03:05:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1429301a91.0
        for <linux-spi@vger.kernel.org>; Sun, 06 Dec 2026 19:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612737; x=1797217537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwPdTeNlipOlgoZ4WnS9kSq1IngUbjloasuHjxlNyJM=;
        b=dC+I1xdV5Sse3g85Ha4X72f3K4dPemmKjV4cTeCY+gTeyZYQSM5Ng10/V2SbSxEsKm
         czwugMaaoPnvKXYXDb12nuea6+NZsbnjc/AZ393UtW9YFXwBxTHZ1QJbmR0ztR6T3yWh
         q8m38KerhHMf0oXGM91sUnA8BLrG+BJ/J1i8p46ENBQ7WZNw8CVxMUJDAJZ+C8GFpqoo
         itBua4VbkNvidreS9ANJ+L89zYzfPfqK8Yo0JWUAYdLcB0pB3IVYH914NMyUZvofakSe
         9YtaMhdhI6racTZWdmqlVBU9HN0x3wgHD13ez+77Zdvdf2KgBChcnkm+PuRJM0UE2BiI
         sHnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612737; x=1797217537;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QwPdTeNlipOlgoZ4WnS9kSq1IngUbjloasuHjxlNyJM=;
        b=IwVY261P+KInVKJg5NN9/L8Xclt2UoOWxXrLfpe2I5rr8d1Ovhi/m8w0VO2Wwaanl+
         QC/ft9N1pF8hJ0O4RsdgPji+Uednjehp9wWEVLtZQpmHUR3PJJnKxgx6ZzqutLgY/izW
         LzYmNffDYmKJ0g6e5zHhhHn37zDkrntqcyH+oeDJm40596MQQKcqWb1ijriOo3gK9Zm5
         whPrflBoL0EoBgXfK56SaigKv47ACCwTzhBEENt57HqMj580Hd7xKnSiuVvjCyh+SCcI
         ShpcmUAOTpKb0z12Yz9+grZp5sK7+4asNKy4XgSpJfD46HYcUZGOXmbXLnrb4BPo24ck
         nfAQ==
X-Forwarded-Encrypted: i=1; AL+hErHqBjc/b1Q0MARutMK2AJq0g961l6mCQUeDkGKTpoIETqBnFgT5Oil2+t9Sn92CPpX5cymH/1KPzsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWskaJZelkkiaDfg2kFmKWVe98dY+UgjO0+lBIfzldeSwg63V3
	yqKaIW/AkC+7wEiMCGd34PGTEAtyrJxq8aGxUj3ejcQOOyKn7s8QyPp2RGiCjhRgyrxTmCuvVqC
	FNSZs9NiEu0qLbq2h3t/LKy15hawlbfUWj4RjWlOaq5ebEPh1qeR6nG1OqfsZhh/R19l5bqk=
X-Gm-Gg: AZFdTZfDq8vSHI87hwwy1CNeOy11JVP3++0et65lFlCYpUenvN3VvfzTLerURocM9Ut
	wNagwo/HHDDl0IIZdZPViGLTOIsT3b7xDbMVgKeMk2IQg8QV24ei1AtNr/NdeKJLxSIjwPZRKdZ
	nknoMEjclib0NdtjvqTFx1CKuSUEfP3XzrZ7BxhVKYUvmNKGWETWmZhqRn6ybUl94p58miWJFAU
	bsRu1zVPQsweGuaPS9M+XcUC5NNRb64AtPnLyRHisfCjzzQMDjndqrDXdHzQkRjvwEbRpoYiJnY
	TmpjqEM/DEKto0r2YwcEM9SbNxZ8GwNmoiXBNWLEvVBEJY8yOy5eUUlQARLuJRLKWkjJXF4+mhw
	TahTGhgbLFFIrmlmZ0YVCyDO4WXaXbAruASn52KIjKG5TyRKZSBVzyM/Fo7IFMrYl9wRu6Kemuj
	wbItQ7H/MrNQ1ww6iegRuhX1s=
X-Received: by 2002:a17:90b:2792:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b5e064995fmr5636347a91.27.1796612736836;
        Sun, 06 Dec 2026 19:05:36 -0800 (PST)
X-Received: by 2002:a17:90b:2792:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b5e064995fmr5636332a91.27.1796612736271;
        Sun, 06 Dec 2026 19:05:36 -0800 (PST)
Received: from quoll (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b80d3b83cfsm1154634a91.4.2026.12.06.19.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] spi: MAINTAINERS: Drop redundant spi list from drivers
Date: Mon,  7 Dec 2026 04:05:24 +0100
Message-ID: <20261207030527.518886-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7311; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=i4fnlS3DUs1ellil7RYaNV4PxW1BpO3vZHrgYrS2Cuk=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFiJ3OABzs3IP+rUFUj1yIJZadBelWA4dG5fQW
 wVquQaXGDuJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxYidwAKCRDBN2bmhouD
 16k5D/9Ost+2zwN2hZnVTZ/f+Z+YAWuiHQLF/Yxdv1QJwBRB1+pooz/rbfJQnev2IbPOLyGdn2X
 nuRMRAfpvp5tKyM53uARVVusuqGPQoqPinzEcZ3QYsgm0J7qZiOupfBeW/oapSNSTrUT2IuggNS
 Qkypi9zM5GmeNv1dtdXA1DGjKtQQzhnZgHUYXTsNikdsu6enddeV+qUxGM96LChOv63mkLDA1fW
 7NMx3W7jfZPMaPBwVsZq6sC0vPWuVL0lQxiN6Hg+cSi04s5LWu+7Nk+rnc9H2vAnfVyhzK5kGhD
 /ORTKVtGrOGSkU3jBL1JEvM1vMaliK+MjfPtT0SKxWnmzwfZmqxchV6yeYN8cHLu5fisgBN0PD6
 UnShlzMla9wWuv0Po+U6AwsJDZtt34bY0Jc+hrb2IImtwlLb4FbYzG42pHSOhtTloGreXqtO2YO
 2lsdeNMcA5yD1hFioaig0m9TYgKkxmiRLD//fBAAQqgKSMiJCuWI5O5LhZ7+dcXLD7R2fAR3YAq
 rEll5FWxtVa/5crkiqbxNBA4/Zd/jZPI0yC2+Oi1ufbb/w3tLEzwVTVXfQaMoBOLbLJ+m+yWeOn
 xcqscndvP9Wa4xzKPm7Cxoe5oMXAudIS+fVfHTfXqoaWG37tOCeWAoahTo2TnLHW3LeA0STu5v7 5+ift6w7udcT3MA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX8CViOaOrA5+o
 U4iBjYvo7+pkeOF90drMElV5pFKKDV0eSfBbuPYZhvXVxJpF+r3h2RupdwdscgZR8+DdoRZA/ps
 P/0cgvof+g4Ie+1lMckXKTFEyb3IkGE=
X-Proofpoint-ORIG-GUID: KHsp1OELrWZOxVGzJlKmxcxInh260Zwz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX88Ey10xWUaGD
 8/D8B5xU0Crq4d/pMbjSBketiNXQheh6ngOAEeZ7we5d+Nh3b3yHiuZhGNPF3byFSo32V+Z25Gx
 +ccxCIbHParRakF6qZHTzF4Eg7dFB+B91znLjdaASAwxv+DApSNT/pvQgko+lL/0HojM9HXZCAN
 WvL51lvzDCfqAb8R+VnOIU0oY/0JwAXNIRVH8SynCch3RPYzsFtjnJ6FlhOU/hC/cFjgzgJFKol
 W5Y+2hD0pTB7K+C/FYZoX/tiztnoXGpcMC/UupMTK14MtKGNXuSXMPlRwoKPOFWBdsKYVzK1sZ/
 jJ7LoEc4YK4rHH7rXRMpoqs7Aw8yp3e3NDbKSK4RSL5inRk7vZQDv09It958i6yQaQfRRvfhZ+Y
 zNuOun0FNcmUJtRjXy3R8ZV3bab2+Q6wzx3Eo8iNvEhPQCF/RDyHQ2UYH3TRw4zOOngpU6jV4KF
 iOG53RHrH19zClnLEyQ==
X-Proofpoint-GUID: KHsp1OELrWZOxVGzJlKmxcxInh260Zwz
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b162282 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gAnH3GRIAAAA:8 a=BTeA3XvPAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=JGXwu8-eAAAA:8 a=JfrnYn6hAAAA:8 a=zd2uoN0lAAAA:8 a=BY5PBP3jAAAA:8
 a=V2NxCb60AAAA:8 a=aow-egSQAAAA:8 a=voM4FWlXAAAA:8 a=IpJZQVW2AAAA:8
 a=440cDlBIAAAA:8 a=Q-fNiiVtAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8
 a=i0EeH86SAAAA:8 a=yC-0_ovQAAAA:8 a=c-n4J4-pAAAA:8 a=8b9GpE9nAAAA:8
 a=sLuR29lIkFDoGf37nhcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=tafbbOV3vt1XuEhzTjGK:22 a=-p01NfQuWD51nzoNXB_L:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=gQW0MTutLl7eKD3OLfcZ:22 a=3L6qF29SlnrayQqPM2jZ:22
 a=gFNbaldVC-z-bsjSTzMo:22 a=IC2XNlieTeVoXbcui8wp:22 a=IawgGOuG5U0WyFbmm1f5:22
 a=d9D1X1bx8dWolqnE4HNT:22 a=ST-jHhOKWsTCqRlWije3:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006

Individual driver maintainer entries (not subsystem) do not need to
repeat the generic subsystem mailing lists in "L:", because
get_maintainers.pl will get them from the subsystem entry.  They only
need to mention additional lists, e.g. SoC-specific ones, or have the
subsystem list if driver entry includes any file patterns not matched by
the subsystem entry.

Having the list address listed for each driver entry is noticeable
duplication of data without any benefits.  Better if entries contain
only the useful part of information.  If list address is ever changed,
then less places would need to be updated.

Change has no impact on get_maintainers.pl output when used by tools
like b4, but when used manually the output differs a bit:

$ scripts/get_maintainer.pl -f drivers/spi/spi-airoha-snfi.c
Before:
  linux-spi@vger.kernel.org (open list:AIROHA SPI SNFI DRIVER)

After:
  linux-spi@vger.kernel.org (open list:SPI SUBSYSTEM)

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 7d326584fa69..e49438a589a4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -823,7 +823,6 @@ AIROHA SPI SNFI DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
 M:	Ray Liu <ray.liu@airoha.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
 F:	drivers/spi/spi-airoha-snfi.c
@@ -1395,7 +1394,6 @@ F:	drivers/input/misc/amd_sfh_tabletmode.c
 AMD SPI DRIVER
 M:	Raju Rangoju <Raju.Rangoju@amd.com>
 M:	Krishnamoorthi M <krishnamoorthi.m@amd.com>
-L:	linux-spi@vger.kernel.org
 S:	Supported
 F:	drivers/spi/spi-amd-pci.c
 F:	drivers/spi/spi-amd.c
@@ -1490,7 +1488,6 @@ M:	Liang Yang <liang.yang@amlogic.com>
 M:	Feng Chen <feng.chen@amlogic.com>
 M:	Xianwei Zhao <xianwei.zhao@amlogic.com>
 L:	linux-amlogic@lists.infradead.org
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/amlogic,a4-spifc.yaml
 F:	drivers/spi/spi-amlogic-spifc-a4.c
@@ -1499,7 +1496,6 @@ AMLOGIC SPISG DRIVER
 M:	Sunny Luo <sunny.luo@amlogic.com>
 M:	Xianwei Zhao <xianwei.zhao@amlogic.com>
 L:	linux-amlogic@lists.infradead.org
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/amlogic,a4-spisg.yaml
 F:	drivers/spi/spi-amlogic-spisg.c
@@ -4191,7 +4187,6 @@ M:	Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
 M:	Cédric Le Goater <clg@kaod.org>
 L:	linux-aspeed@lists.ozlabs.org (moderated for non-subscribers)
 L:	openbmc@lists.ozlabs.org (moderated for non-subscribers)
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/aspeed,ast2600-fmc.yaml
 F:	drivers/spi/spi-aspeed-smc.c
@@ -4626,7 +4621,6 @@ AXI SPI ENGINE
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	David Lechner <dlechner@baylibre.com>
-L:	linux-spi@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/spi/adi,axi-spi-engine.yaml
@@ -4657,7 +4651,6 @@ M:	Vladimir Moravcevic <vmoravcevic@axiado.com>
 M:	Tzu-Hao Wei <twei@axiado.com>
 M:	Swark Yang <syang@axiado.com>
 M:	Prasad Bolisetty <pbolisetty@axiado.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/axiado,ax3000-spi.yaml
 F:	drivers/spi/spi-axiado.c
@@ -5607,7 +5600,6 @@ M:	William Zhang <william.zhang@broadcom.com>
 M:	Kursad Oney <kursad.oney@broadcom.com>
 M:	Jonas Gorski <jonas.gorski@gmail.com>
 R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/brcm,bcm63xx-hsspi.yaml
 F:	drivers/spi/spi-bcm63xx-hsspi.c
@@ -5615,7 +5607,6 @@ F:	drivers/spi/spi-bcmbca-hsspi.c
 
 BROADCOM BCM6348/BCM6358 SPI controller DRIVER
 M:	Jonas Gorski <jonas.gorski@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/spi/brcm,bcm63xx-spi.yaml
 F:	drivers/spi/spi-bcm63xx.c
@@ -10663,7 +10654,6 @@ F:	drivers/dma/fsldma.*
 
 FREESCALE DSPI DRIVER
 M:	Vladimir Oltean <olteanv@gmail.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/fsl,dspi*.yaml
@@ -10773,7 +10763,6 @@ F:	drivers/i2c/busses/i2c-imx-lpi2c.c
 
 FREESCALE IMX LPSPI DRIVER
 M:	Frank Li <Frank.Li@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-fsl-lpspi.yaml
@@ -10813,7 +10802,6 @@ F:	include/linux/fsl/ptp_qoriq.h
 
 FREESCALE QUAD SPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/fsl,spi-fsl-qspi.yaml
@@ -12197,7 +12185,6 @@ F:	drivers/crypto/hisilicon/sec2/sec_main.c
 
 HISILICON SPI Controller DRIVER FOR KUNPENG SOCS
 M:	Yang Shen <shenyang39@huawei.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 W:	http://www.hisilicon.com
 F:	drivers/spi/spi-hisi-kunpeng.c
@@ -15777,7 +15764,6 @@ F:	include/dt-bindings/clock/loongson,ls2k-clk.h
 
 LOONGSON SPI DRIVER
 M:	Yinbo Zhu <zhuyinbo@loongson.cn>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
 F:	drivers/spi/spi-loongson-core.c
@@ -20295,7 +20281,6 @@ NXP FSPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
 M:	Haibo Chen <haibo.chen@nxp.com>
 R:	Yogesh Gaur <yogeshgaur.83@gmail.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-nxp-fspi.yaml
@@ -20499,7 +20484,6 @@ F:	sound/soc/codecs/tfa9879*
 NXP XSPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
 M:	Haibo Chen <haibo.chen@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/nxp,imx94-xspi.yaml
@@ -24139,7 +24123,6 @@ F:	drivers/media/platform/renesas/rzv2h-ivc/
 
 RENESAS RZ/V2H(P) RSPI DRIVER
 M:	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
-L:	linux-spi@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/renesas,rzv2h-rspi.yaml
@@ -26178,7 +26161,6 @@ F:	drivers/net/ethernet/socionext/netsec.c
 SOCIONEXT (SNI) Synquacer SPI DRIVER
 M:	Masahisa Kojima <kojima.masahisa@socionext.com>
 M:	Jassi Brar <jassisinghbrar@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/socionext,synquacer-spi.yaml
 F:	drivers/spi/spi-synquacer.c
@@ -26814,7 +26796,6 @@ X:	drivers/pinctrl/stm32/pinctrl-stm32-hdp.c
 
 ST STM32 SPI DRIVER
 M:	Alain Volmat <alain.volmat@foss.st.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	drivers/spi/spi-stm32.c
 
@@ -27268,7 +27249,6 @@ F:	drivers/rtc/rtc-sunplus.c
 
 SUNPLUS SPI CONTROLLER INTERFACE DRIVER
 M:	Li-hao Kuo <lhjeff911@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-sunplus-sp7021.yaml
 F:	drivers/spi/spi-sunplus-sp7021.c
-- 
2.53.0

