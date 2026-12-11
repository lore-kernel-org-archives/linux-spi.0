Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997215;
	b=Gt1mcpdQoXCIZzec/VXM7CWxPjJKDRNQintwTjyeNDVDRRVar1NHIvXciAVW3v/D9cA7
	 eemZ5+/d0cWFVgxSy7ID9zALHYSI6pBZGCEIGHRTCop2o8aUGeKG1ibLJHhvsmSzZf6/f
	 E3uBd0NKTN0m35d7IKxwPf4/6YhVXAeUrsomWXyJg/++PDVFH2u8UQW+Pxt8wsNt05Pd4
	 Z1T+1IZKlvwPLfk5yssGLaq+iejHc/O5+tJJIK75jtmqFnUnAOP4qPdlsKDi5d1y+K/Iw
	 da2Y1H28OyIZVJEPyr7tfcxy9LFs04VDcYZRa3OUL2wOXaRvCWceFGFzAZn0xdYVl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
	b=jlUjc5Y7AnK9sLHlX/XGXYwVNLz0/zSn+t80WdxPdDk4ZtbEohoHNFq67hu9iNHyDpSF
	 99xVGf2g0TLMMB9O5tesHbiyBuPbswBVFewuEOSUtYuofIPOxZqDxspTKlcAub10yjpgG
	 Mu8xq84i7vaYu1w5/DItKOE7lJq1Pzr/YeBEebhDGCBom6afHtcOjXMmIdJEWVUkaFI6C
	 foRrnRNvpGisuh2QodeIvqVT17JB28f9PjKUf1YSiieZjCxUer3gkFp3qfKEzo0U2YU10
	 n8SxniwYf9IEhRfZRN4JC6wRhqV8Sxe2/M/Hv71Zm4vZGcOHdwc5EKnKPXcbGriWZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/0eOfXO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B110606A327
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 13:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B110606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/0eOfXO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCfa074233
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fGxz7oGFU+a
	9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=; b=a69N+IzXtSJ/CBiMH1a2UKhIDFR
	oO/2TMUw0nxaC7gt5t+Me5RayB34GV5RFy55FKwIDo+TS42OR09mcOZuPIX7YPue
	RQkbBjhnpP9C1zhlsi3jV8mdhMLBNc4fmkiRw2U2H5OMY0SKmUZjN+aLDItOFp+y
	8oHntqwnmhcXsIQGrrGu8S5uC7+onyCcvOuNMfQOK/Hqp+gAj9PB6qILMa87Zoxf
	8OWPsB2PKsLLUclW1uGZhI9i7SDkAo0EPZ9LaLjfnkH41e0XEtodgCeJOY//mPD7
	s0u5Xon/Bpu7SyRzAMrsO5Whx2OGVS8a3d3uO+j7njdKZCBech5svucrIaQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91h93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so657412a12.1
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 05:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997213; x=1797602013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=g/0eOfXOxepa5quvM3z/y8Vd41CXVyd+eZg14qBzNs+PQ8d5PF+7ZMVf+n+gj12E45
         Lq7+Kb5vzm5p98spNoWKIEH6WJftfnNtMGxkVzBrjFrvU1lTDhaDUqKBN0y4zeE+kgaa
         Wn2C0MzYdbhYvA7FgC3m98MaXtlwXTpj/G9uAbt/p7jNzFSIwXk7IfbBRAX2tRbzZtQS
         7EvfSIeQwGb1kU2dR0tW06dJnleUM7Dd0lP+Z8RvV6RCBCINep/nhrViglVP1CJSg/HE
         XXdVWlpCvKTj7Gmr0BrzgOjSZhfwijE54jIWrMNSG20Em4TLoTUrzOW07Hl6jxT57UcH
         wCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997213; x=1797602013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=JT1D8ImY3v6+bjK8X9icUk3LsNqiqWLe+ZKBrrKjRqwueBr4QIW+wl8hf195PwNyRx
         NbzEJmFzqJ0yc/MoxhNgBR13heOShzqO/4pKyBuoNcZeq8WpNRs77NinsJEZmCM8mMTf
         51qPlfEsQt0kYGx+Dh8hJ4dNvCnqrqsMwgwn6MnNcPMCluxMVN5TeonQMadkUl9cYjR+
         zN+ezTIkDncwTTwE+YRX9rvltCBV1HmLR7mm0RDiYVHvI4I9Ji8ttSNeIEaYT3Kf1Php
         GflLBtilgWxpqc/nuQocOsGS73948d1JYeYakxfUkHqWmLlMZ9bw5Uu6Ft7FC/LhqtLH
         5nmw==
X-Forwarded-Encrypted: i=1; AL+hErGl+qtS2uO1PWi3HsBciOfoqoNnpfHg1MawMmjvByPh5rtFuQPXYozn1rC6BF2JXSPk/xC9rqJXMIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uECLW1CSzTxJCWxVQVPyNwmrH2Ht8Mi5fx5isCrXtOCyrrJvsYo
	cpM0PFX+bjw0EjPDhFfYPsImscwVFNtCfX94pfddRYw6jNLWruONLEQAa9Bbjl6jhx1gVL67C6A
	x5YNi/cxNsFCmLPrvbYi02axxkQnX7XJlkLdJa9Ho+wh0YvTD5z29hQqg49QF+icteASWSmc=
X-Gm-Gg: AZFdTZd3znLan84m/CfcLOm7y/1JyvyXMLHPqz08pV7bx+wbMHURbD5QqNgNsnvFm27
	lEW6ZGvWNdabov3w7YtbAM9qKgpsw2W/y6pcGIf8iLUjP2Wc8mCFwCRnaCQaY4x5Jo4E55bL7LQ
	N+r7J2/CKJ09k4WG8sA5NUY/KPq11J3nhpGqvJAIWA6k1Obdw/o+0Polldu4bPM7OZCsXKxmkh7
	mn7L348GND6aNB/uZKmXgA77smnglBh42QlHn4aqOWpd9fzJQD66LTwQunNUAVpQOTq+v9WcgxB
	ipyNLjYol8ci5og337JsuXgK12Yf7BBczu25JKULtiqT4j6B/P0atfiPwkl/b7kBFuGYfY2zS93
	T074roYQxsHPE2WsDXMiWbHs4UAxrStHPoUMzczyOnGUaFclF4lNyTxX1i+topUGNXLarbxeQHg
	m6geXv+XF54mT6ZwzqvYG3R2MmpJIqSzC7TNMOGmX3x3dOfCQ7MXbOISSw
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597975ad.27.1796997213143;
        Fri, 11 Dec 2026 05:53:33 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597715ad.27.1796997212642;
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm19105825ad.54.2026.12.11.05.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Fri, 11 Dec 2026 19:23:21 +0530
Message-ID: <20261211135321.1183878-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-rich-objective-grasshopper-f0cc9c@quoll>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com> <20261210-rich-objective-grasshopper-f0cc9c@quoll>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX2aF48kFbgCR1
 mhX0/ovI9uphEbKeVyYiH78nfNaoxmvrMRlHRnUCV19qco/2qf51gLBsfXKX7lecVkv07rJm9aA
 J7guhKUgI8axlyeJErOF56WQUmReETk=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c005e cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZznxuazA9NXHp0D1A7sA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: N0NY83uMexY3fL0j88T0zNYMzQvg2Cme
X-Proofpoint-ORIG-GUID: N0NY83uMexY3fL0j88T0zNYMzQvg2Cme
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX4fFlmw8o0EZA
 wnU+lJfIQLGpbZ0Se54bXx7CozyCXH4A8uZMVNOeLMjJnhkZFRGUekHLYxdI03nlziPjFll+MiE
 oZEbSyj/xWIMZLMsFMjLXYL9JmMLkkGTvEWGvKP0jbnNPOruPceRgOiPb2Sb7CPXVJie1fLXJus
 Xg8NnFWH5zGjPuhIrLKMw8BDAXj6My359jK0ySp4ekcDpn2Hsb3vlN9OgEsX7BFn+BOXTntiL+U
 N/odkukma7qYJBXss/I432qIc0oNS7bRrwmht+uI/7pIzYjT3lvD8mtKBlhBvYGXtaPk5OxLdYc
 iLq0vWuyEwz6qfYlXiHmFkVhjna9UVglUA7mlF6fIFrzRqw/OvyI3f+eJe1exkgkh67Pw5a8vAH
 DZSQNv9dO8iAnwa7vqHccsv0bA3Amhuz+j5Y70yerQus3iWwDf8DR9g7X6egeGgiP9eENmR5f6v
 NXv7Y0xeSUr3cLLcvYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:27:33AM +0100, Krzysztof Kozlowski wrote:
> You should have retract all the v1 patches you sent. You also ignored
> message from Mark :/

Sorry about that. I missed Mark's mail that v1 was already applied and
sent v3 as a full patch instead of an incremental one. Please ignore
this v3. The follow-up against spi.git for-7.5, with a Fixes: tag, is
here:
https://lore.kernel.org/r/73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com

I'm also replying on each v1 posting that was replaced by a later
version, so it can be dropped.

Yadu
