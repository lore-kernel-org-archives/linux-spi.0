Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886855;
	b=4Y/U0KPw16OKWQOAHMf3sN2cnVwyU7iEOVRUKLW6fz1x89kC/V1enO+jrB9uw812amtM
	 yVxpO4Wv4mVn3nsvLJObTsW1PKvC5oXcuCxALgc47YpK4e9YTkc7wAsRhnTPW9GlHGUQJ
	 nqEkdZXfYj5NOEQk89gns6z+t/VCsD7fsrrL37EmGOCavTkG2ZuT+lBJMW7H3AYOBJDuy
	 opQ3zia7Jh3sh/7pGJwRCsnCUB6I82nz7VARjVtLWnMdWlAygb18xnBsX09u2uYydCtQK
	 ku4S04M2ic8Yg+GA5yAW9m9tFvOy6pWXsMPreaVXlGnID2fmAL3nHmU32CcGxq3vuUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BBS2+YTPgZZBxapupPFTUMzvdTPK1zNLJX/zHHmiTZ4=;
	b=V2wFx9RgYOxN8hw1myJwoodqzt0pM1gLa7aK564WDsyEP95ga5VAQyFpWmFjhdv9M2Zf
	 xJaauVzkXqBj/LhiVykgGAK0Yx6eb2CPdh6EYymRi4pAUiw/k9vX9pK8+5jujIIHcFjBG
	 VukM69gTS4G9Zcs6gQFo3egofsSde3gnT4lBMFgS+JfcOMEbfO5PdRaM2MuhbWEYp6H4E
	 xRpEzOI6f48bLTrfNnyTmaJvyv1HZwc0cNU4nzer3E+J056KU/wuRQTKMUCjxTscKX293
	 1sd6avL3hbXAksN8jDCzKG+6U2sZIzCwf3ORJdmO8ktTXKTpShIV1ieoIz6H4h3gUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3VVYL5p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgLWIVLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FF4606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 07:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7FF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3VVYL5p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgLWIVLE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2nBki2019490
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 07:14:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BBS2+YTPgZZBxapupPFTUM
	zvdTPK1zNLJX/zHHmiTZ4=; b=D3VVYL5p9GcGziIyAXPIzICu4SQsWS/se4eTr8
	GhLTUSjX+jIrxij5IMl+oh3dzZoKejB7KIzkzmfd8SYEcJJ0ziVlL/9DP/mm3/JF
	WlK6o4ueG4CoB1RxCOrjZ805GGNAsi7nDfOpZMGYFwZEd6MQMRc1DMA4+VKGoHCH
	O7rXdk8AF6/dO4JpWTu5G+ryAnS7AjHjNEZJoIstwqAP48zzKQSFCA4AWbURmFZ7
	jqMMuxi/qi2MYrzPdVlizYGFRBfLezg1Yx6ej9tTJgqAh7PXhGkqHzvKLAGZC/2B
	lDaaLo7zBwTQ8Ui0EGK/m2R/KXtydUhArqYW454cits+MLPQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbu03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 07:14:13 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1882728a91.1
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 23:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886852; x=1797491652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBS2+YTPgZZBxapupPFTUMzvdTPK1zNLJX/zHHmiTZ4=;
        b=FgLWIVLEbVI5EeuSc0/dfiPOjBsk6jaqihKbZM5ZMUM1HIZqfbQv7UqjevpcJdUg+E
         J2tvdzRU4uRIpvuBOCEFmZMuuSumVrFMh/Sg+S3BdhBOJeSas6I0mFg+7pgjnDeng/O/
         E4eMRdw6L0Kg0hr6P3rLrVS5Dt6xkFQFSSGHnuvIiSN46D4keQGHS+LjAFH90Z4VQj8i
         5AxLcDj1KdmOs058cvjoknJz+y17uMfKKn1LzfHle7soZpKoygxG4A/kOs8BC6wm1TnB
         5KLDKH9aAzXz8mGGxQ8lf3zSSCv1urzczhpE7jql58H6LR0T5F4gzejQXGLekv5Tgiwm
         pW5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886852; x=1797491652;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBS2+YTPgZZBxapupPFTUMzvdTPK1zNLJX/zHHmiTZ4=;
        b=SC7T/IB6SGv4CasZ2y09xQwkxJiuJKjqDXbWUatgsUotTo3TykQFffBUAvg14JxtWp
         9Gcr4FDBupEg3eI7f/WP9vswxGvjjhzO0adhPK6+tPjzhtDITrraycWwiRbctXE97zMB
         UWjEYXcuyxU8g5kNOUi+8HvZKmyL3gX9TvOMa5DfkBBaVqBx8de3xjWqlerjobAOUst4
         Lm67/gvYxan0m+F+z5PBHqODJuZD2NQsHbZt7pnvIYhyBpFMPE42qMDIO17vJP13JMpH
         cC1QLDrt4qNOQudyNJag/MZoqivojkS04XB/dK9RQYFUwmxGuVOUHf6ZRekmoK4cCWVJ
         SIog==
X-Forwarded-Encrypted: i=1; AL+hErELHJDdeAfbd+YMBbzbYHzKdwjwxtL3yE6WON8ueZBOYbU68POSGrEogeaeLF2LVTHTY3K0vXO8XHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGSAR5nENyslFyt6A0hExFJoY3uMNVjMjdW7T/DMVVgi00K//t
	f+VjIz8WKEVg61Qggv5t26DZCnPSSl1O9u9My54BPK3tLhWKJwmnM/efjeUCIh8JWCFTSq/r741
	B9lAwE/IF1b/IP2IdzqsFslfm74mfN0jZxZFrOoKnIi4+IBwKboCpDlumNs6jU2AaaBbiTrU=
X-Gm-Gg: AZFdTZfT4sBoMKpfsfHaX7/ZBtYRGOlfAihzmO9SCqCC9jWl0DUwSmLmigYM2PhZSyC
	wIH6T4WFjycQ4JrwDU67N7kxsCe7Etf7SsLJ3Ljq8cvsRu5bBD9f22Oz+ERoi0dt//81wkoOLcS
	FclIG+XJReXFNln6jPe8ZdGhOEFB3d1w0IYP7zscyWoJQGsRkFKauifUG6bfMXcY6Pk7EY/hlct
	oMjorAB24kq0piOxpOQuFGG/Hq7TCK/S+p/e0v6XoHJQZ2rsxbhLpNtDVLqlqtsiFGWYLAjKfVP
	lq6rTaOdpZckAwQAWINeH+v//U5jslt/TJRK9LZP3fD7dmCaqt5d6ezmaNeyzQ5WEX5eqaCt16x
	YdVHsK9J+9iOlr6gbQY5Nu6d7e2DVkXsBKDDiz/KCwWRRiNSnN18cSQ0KrJdnq4DkuL1JBdsKuQ
	HODXhBXTWDGNdXtqzw2vCOMRg=
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5240488a91.17.1796886852314;
        Wed, 09 Dec 2026 23:14:12 -0800 (PST)
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5240466a91.17.1796886851816;
        Wed, 09 Dec 2026 23:14:11 -0800 (PST)
Received: from quoll (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065e003sm2014845a91.16.2026.12.09.23.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:14:11 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2] spi: MAINTAINERS: Drop redundant spi list from drivers
Date: Thu, 10 Dec 2026 08:14:02 +0100
Message-ID: <20261210071402.21414-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7409; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=VoLUD5zqQeciym+U7L1ZYPRwHHIX4IDGEx9NfjzO5Ts=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrGlE6Gc4uyACY2k7DAbbFtXrATA0RlS+Zm0vUM
 NX+Ml70kmCJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxpROgAKCRDBN2bmhouD
 18pUD/9q6Hpg0+/juwXen84q4EPxGZOclihkI3gG5GdB/SQAIOfKE2yZWjpH5O/sJluRLTSYy3A
 wu43U7RsMckH8cpz6e/Br9zwrJWGwv0EAGqfLaHd88fCvUGMpucfEbBLTPf69mXXseYTADhaQz3
 tSatBVqSHKlyocvp1ilqPaeouMM05SOSriM7k+UrdLM06silH1KBX2h5UobVio/S6GFJIgIE1TK
 cKaTUAIzwLHHa40fbeLQfapvmUsUDSaofASyg/OUUElIfhDE1CAjIw+1eR7pdjT7W83cx4imNL9
 Eek3SwZv1R3nf25r47mBDORxsOSWAJnYvKnMASsDGTlavGCJA991vpC5LjXlvOW/OXszM9bNqjr
 62jwkBFW5LwDNA8Vo0WIqqtbZ+rrLZ+jpB5Q7tcBZ6IxjJ8jSSkk85VxVLrAnNCQBcrzQHGiGFB
 eoEIHTFBW3G8c2gFIQ42LmDkF9ZbGxITWEgP7isALN1o4+eNqvLRbOjQTrYeXPKLXdcNrQsjV+w
 ivgnDDrZ6BSOt8hmr2RQekC9vWLar/kKQKgYWcQdbh7g5IR5GTUVRBvFjZDfqoCida5ddAcaPgM
 1ddxW6FCiCXpDZC9ghwM2J4VhqfUiJ6ssE8qBtttQaL2+kwo8TKTVWf1Vca0Sch+r57P0+87kF2 BAKYkd/OzZJNLDw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 3g2h5aZRfo1uxkYYpvZiFjSk8h5IhmAp
X-Proofpoint-ORIG-GUID: 3g2h5aZRfo1uxkYYpvZiFjSk8h5IhmAp
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a5145 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gAnH3GRIAAAA:8 a=BTeA3XvPAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=JGXwu8-eAAAA:8 a=JfrnYn6hAAAA:8 a=zd2uoN0lAAAA:8 a=BY5PBP3jAAAA:8
 a=V2NxCb60AAAA:8 a=aow-egSQAAAA:8 a=voM4FWlXAAAA:8 a=IpJZQVW2AAAA:8
 a=440cDlBIAAAA:8 a=Q-fNiiVtAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8
 a=i0EeH86SAAAA:8 a=yC-0_ovQAAAA:8 a=c-n4J4-pAAAA:8 a=8b9GpE9nAAAA:8
 a=sLuR29lIkFDoGf37nhcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=tafbbOV3vt1XuEhzTjGK:22 a=-p01NfQuWD51nzoNXB_L:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=gQW0MTutLl7eKD3OLfcZ:22 a=3L6qF29SlnrayQqPM2jZ:22
 a=gFNbaldVC-z-bsjSTzMo:22 a=IC2XNlieTeVoXbcui8wp:22 a=IawgGOuG5U0WyFbmm1f5:22
 a=d9D1X1bx8dWolqnE4HNT:22 a=ST-jHhOKWsTCqRlWije3:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX+jsfE7VB5E2v
 e1nFmmNythkffagUEl9l/Bg0vZo7VwGfH9uj06OAV0jc7vblhukqOndzS7PvuUlYIoXm7G6dmnG
 gkMEbQuMwwYfzQGzIRzqIuT/oBraxbY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX7cxdwGTtSS2E
 rcBr5bu8WYLUd0R9jEZMpr0gTJI7RQC8+u8scyWSxnKYo6miSV43aqD8KyTVOlcJ1/xVsj9ospH
 MhxZHp1Va66zKBqWq7ziRgnesA3I1GAGNWYI0rmSlGPUo/KHlp3Awo3hnZgU9rKghr463J0Ouc+
 L9Nedb5xLfL8U8WB4FaDbFp7eM05/JSpqzQh53yGEFz/gG/JyXR/SUuSpoMSlTHAHZ7T23WbPI0
 wZfroD5uGLXGXpL2Xq0sPVYyPioiC8p8ptmK4A/U6u3l96eC+7w0zaCDF+nkEHsG9lWd+TTI4Fc
 3mwYrcEOjcFpi7JRmD3L2bWsSk0ZUroh9TAS0Egt5XAfHSLF6S1VIr0wgd0VC656MNQ3/KmcT5w
 vVutxbSNbuz3vui4DwJAoeiiJpRNK0En41U08ZYYbNdktqjUZQsVxmIdkNVm+N/5/NMwKONFfVz
 pMoQ/CYFYf0WgjZ2vDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028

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

Changes in v2:
1. Rebase, did not apply anymore
---
 MAINTAINERS | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 003ab834283e..c3714f0ffb36 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -833,7 +833,6 @@ AIROHA SPI SNFI DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
 M:	Ray Liu <ray.liu@airoha.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
 F:	drivers/spi/spi-airoha-snfi.c
@@ -1405,7 +1404,6 @@ F:	drivers/input/misc/amd_sfh_tabletmode.c
 AMD SPI DRIVER
 M:	Raju Rangoju <Raju.Rangoju@amd.com>
 M:	Krishnamoorthi M <krishnamoorthi.m@amd.com>
-L:	linux-spi@vger.kernel.org
 S:	Supported
 F:	drivers/spi/spi-amd-pci.c
 F:	drivers/spi/spi-amd.c
@@ -1500,7 +1498,6 @@ M:	Liang Yang <liang.yang@amlogic.com>
 M:	Feng Chen <feng.chen@amlogic.com>
 M:	Xianwei Zhao <xianwei.zhao@amlogic.com>
 L:	linux-amlogic@lists.infradead.org
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/amlogic,a4-spifc.yaml
 F:	drivers/spi/spi-amlogic-spifc-a4.c
@@ -1509,7 +1506,6 @@ AMLOGIC SPISG DRIVER
 M:	Sunny Luo <sunny.luo@amlogic.com>
 M:	Xianwei Zhao <xianwei.zhao@amlogic.com>
 L:	linux-amlogic@lists.infradead.org
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/amlogic,a4-spisg.yaml
 F:	drivers/spi/spi-amlogic-spisg.c
@@ -4222,7 +4218,6 @@ M:	Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
 M:	Cédric Le Goater <clg@kaod.org>
 L:	linux-aspeed@lists.ozlabs.org (moderated for non-subscribers)
 L:	openbmc@lists.ozlabs.org (moderated for non-subscribers)
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/aspeed,ast2600-fmc.yaml
 F:	drivers/spi/spi-aspeed-smc.c
@@ -4658,7 +4653,6 @@ AXI SPI ENGINE
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	David Lechner <dlechner@baylibre.com>
-L:	linux-spi@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/spi/adi,axi-spi-engine.yaml
@@ -4689,7 +4683,6 @@ M:	Vladimir Moravcevic <vmoravcevic@axiado.com>
 M:	Tzu-Hao Wei <twei@axiado.com>
 M:	Swark Yang <syang@axiado.com>
 M:	Prasad Bolisetty <pbolisetty@axiado.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/axiado,ax3000-spi.yaml
 F:	drivers/spi/spi-axiado.c
@@ -5645,7 +5638,6 @@ M:	William Zhang <william.zhang@broadcom.com>
 M:	Kursad Oney <kursad.oney@broadcom.com>
 M:	Jonas Gorski <jonas.gorski@gmail.com>
 R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/brcm,bcm63xx-hsspi.yaml
 F:	drivers/spi/spi-bcm63xx-hsspi.c
@@ -5653,7 +5645,6 @@ F:	drivers/spi/spi-bcmbca-hsspi.c
 
 BROADCOM BCM6348/BCM6358 SPI controller DRIVER
 M:	Jonas Gorski <jonas.gorski@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/spi/brcm,bcm63xx-spi.yaml
 F:	drivers/spi/spi-bcm63xx.c
@@ -10712,7 +10703,6 @@ F:	drivers/dma/fsldma.*
 
 FREESCALE DSPI DRIVER
 M:	Vladimir Oltean <olteanv@gmail.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/fsl,dspi*.yaml
@@ -10822,7 +10812,6 @@ F:	drivers/i2c/busses/i2c-imx-lpi2c.c
 
 FREESCALE IMX LPSPI DRIVER
 M:	Frank Li <Frank.Li@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-fsl-lpspi.yaml
@@ -10862,7 +10851,6 @@ F:	include/linux/fsl/ptp_qoriq.h
 
 FREESCALE QUAD SPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/fsl,spi-fsl-qspi.yaml
@@ -12247,7 +12235,6 @@ F:	drivers/crypto/hisilicon/sec2/sec_main.c
 
 HISILICON SPI Controller DRIVER FOR KUNPENG SOCS
 M:	Yang Shen <shenyang39@huawei.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 W:	http://www.hisilicon.com
 F:	drivers/spi/spi-hisi-kunpeng.c
@@ -15873,7 +15860,6 @@ F:	include/dt-bindings/clock/loongson,ls2k-clk.h
 LOONGSON SPI DRIVER
 M:	Yinbo Zhu <zhuyinbo@loongson.cn>
 M:	Binbin Zhou <zhoubinbin@loongson.cn>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
 F:	drivers/spi/spi-loongson-core.c
@@ -20394,7 +20380,6 @@ NXP FSPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
 M:	Haibo Chen <haibo.chen@nxp.com>
 R:	Yogesh Gaur <yogeshgaur.83@gmail.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-nxp-fspi.yaml
@@ -20598,7 +20583,6 @@ F:	sound/soc/codecs/tfa9879*
 NXP XSPI DRIVER
 M:	Han Xu <han.xu@nxp.com>
 M:	Haibo Chen <haibo.chen@nxp.com>
-L:	linux-spi@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/nxp,imx94-xspi.yaml
@@ -24234,7 +24218,6 @@ F:	drivers/media/platform/renesas/rzv2h-ivc/
 
 RENESAS RZ/V2H(P) RSPI DRIVER
 M:	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
-L:	linux-spi@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/renesas,rzv2h-rspi.yaml
@@ -26289,7 +26272,6 @@ F:	drivers/net/ethernet/socionext/netsec.c
 SOCIONEXT (SNI) Synquacer SPI DRIVER
 M:	Masahisa Kojima <kojima.masahisa@socionext.com>
 M:	Jassi Brar <jassisinghbrar@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/socionext,synquacer-spi.yaml
 F:	drivers/spi/spi-synquacer.c
@@ -26925,7 +26907,6 @@ X:	drivers/pinctrl/stm32/pinctrl-stm32-hdp.c
 
 ST STM32 SPI DRIVER
 M:	Alain Volmat <alain.volmat@foss.st.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	drivers/spi/spi-stm32.c
 
@@ -27379,7 +27360,6 @@ F:	drivers/rtc/rtc-sunplus.c
 
 SUNPLUS SPI CONTROLLER INTERFACE DRIVER
 M:	Li-hao Kuo <lhjeff911@gmail.com>
-L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/spi-sunplus-sp7021.yaml
 F:	drivers/spi/spi-sunplus-sp7021.c
-- 
2.53.0

