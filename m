Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425751;
	b=bA3xfvTH5MboTjzTaEr6FA2bQzZI1b1EVKF5YpN59UgUvrzJInRniEvYOmXhnc1LcsCj
	 3v+lFQ2XwaMi811ObyMhpYDD3Erq2lgQ5ksLjn/WN6GWVP96KblQ5u/dQPZD7MizoQgpf
	 7yeyE/1OoidWemYPFPs4+d0e3vx9tHujiRY/jhUO/NEbKMG5y/P0oOgVqiMGPsvwuSow3
	 ff0E3RkV5djRRD3V137lIwSK0XZVYsdjXPrnCpQMKuoDpyswUhiH97cHN0/bOhzU8BNWP
	 z07wmkfNT0uu0HgmHUjs7GnP7RxkJUCx33538OVXSOsd4Xun/rABQG7VHlasO/iXUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
	b=C1pNaXYn4+X1pp7TBlN9M+HvHUBZAz4pzDx7NXRhzeEr+RaUBe9wEpceggE5Whj/gNjc
	 dEAQfnLR1+mJAYuBufiCIykNKF6TzTHBpLpIVv06fhWKy0XaI+Yvz/GLlrtskOYPFenev
	 OR6/YmBoJbmwH9NB87Ae5wpdU1XR6sKLFjAEAl5x6FgfiVu50b3w4J0y+KY8VeTXW12j+
	 jfclrvZdq8BrFN7m97PcitP8OHjdAO00yyYp5K541FKEhcbbf/68xjzceY9J8bFscI5Bx
	 O5+rI7N6iPDO/xAYQL1w5zOvTfncCR71p08mFMnGWexm9Mit95OWd9lYtzBFr1XYZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJ1vYns3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+P1bVe7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E3A606A322
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 12:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJ1vYns3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+P1bVe7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEUb3506326
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=; b=hJ1vYns3D/CaUTNE
	jlVOnH2ajU2errdkWmX5omo9FaxRVWYecRn+21t7bsRUafW58UZXFimPr3AT3UvX
	uZO1pCZUkMGku36yiiL7qOvqqo54aty+38t17o1yGSwAILwWtaBDkW44mA0UQVJk
	bE5QqJDxaUrJ/9UDhvPEnfZQ+gGXQDPpfpAGKyT4x6RvtK17X8pvtK08uhEhNNfU
	DuzYzkdBLp4Z2FmtWpDMcqmzF5lFFW5COjL7X19yB0KnwcoW0IYYn/rC5yinmoIp
	yDfjHN7i4JtXki2XKQPDyB8g6mIpPJY5QQlcAA+xgfSsozfth2cBOlDmDR2JLANG
	oqIsow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u15p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539474efdso465042a91.3
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 04:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425749; x=1798030549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
        b=Q+P1bVe7qbS1TdHekppgev8wsg/fo34ejJbQA0L8ek1P+QhbITaYZRMpnsTGqGdI4S
         8nWh5t7u7K7Mka5yF8pQ6BXie306NNr0/JQm7Y2Qk7Ikdu0OX1pAnea/E5Uap0I4RbUS
         5L95+fxTDov7nDK5qgaiNigeXYL6lcqTCq2d8nboaNasgD+y5EeDq9d+bLddlOyfDwey
         1s/2OVjKbtqh2cYBRHvYhI8LNLuKvwvYW/x9jYM0oCt05tCIAczsPmN0FNCDN9Z5SMe7
         w/L4maT4lnLgsZ633jfBusiGSgwGz7b5+UQcR1F4TzqpHIyA7ED/YYTtyRYGXGYmqS5H
         y+nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425749; x=1798030549;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
        b=fWoyvbYB7UYlR+8OjRhqfizt2DMeqEcs4PCCD5J42sKm107YDL+oSiVbMxB5G/bGgI
         W1LCNbkudYdA0HIg+6Evakei41Y29QtzWCq/1bZIYH2Iv/sEal8iUqNME0PcmNJJPfQh
         kdhKNq8ZbGHgYDKgogHdpNi57bg/2wium31QY3RW8J8jzMt76WldaZNmuNpRCcElp5O3
         /aphWaeUEaqPOs7h322o8s8qPxocuA70dCsjsQbH4D2ZAuxeGeikyrXTeC9QHdgSVse3
         /Dy5qSHON/v/S5F3T3DQU0gFzZpsJJNugXLH/KGDqVte3/VleKECy0SIvgXq/NoGA2+d
         22KQ==
X-Forwarded-Encrypted: i=1; AL+hErGrgkXQwvxgQjxeBtXROzkgfLfaheMat6SSovHI5uXi7QgtG33vtmO1RwFiqaipVWqE5jelqzl9SrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuE0S7nLds5ZPEI+GnKcGEH8ONX8mDXn57C2/QsYHdL46RHmNg
	RYiYai3w6V9DwdgXz8UXQGlFzuQpaz84KRF45HC2ie6fm1UihnOfUwRY54DoU17kDWZAIwl60nj
	6iGlHgib0OztFxIUcWuzGyFyUcUbRP6xHsMTYDdOy/WuG2QrAjydMAE4CQKP3u50=
X-Gm-Gg: AZFdTZfJvJJPkQJ5b8lGCBs+DfSco+6GC/gSTVeEz+kCB1JogI5lbMAREdp1/dOCLPD
	FXfxJVfKIKNcEHaP8RY9uIKw53yzcb4qKnvSdoS2lZ1MKKWir3Kb2XY00Jyqwm0vC+TXQJkFts0
	92r42s64WuRmqmrLMamdARVl0/aP3kawApBFpjok03JD3UccnolHD+wuQgr9QySKUfn365tLQv/
	LfVUnpllUAof8/YBgMKVVAtoZX8pZM1kbTZqhjSVXofIvxJYQMiFMPYs/K2lF/WzPZ/1jS0Eh0J
	23cp5FSLhpuYGviTTwBrKOHfpiHwocJVu8s8zHWTc71qqpApQoESMySNmD06QCI4dzVYbIupkou
	TEbnWGLMKh0ff9Ivtbl9QC4XLliNM1tmVwuB3QvbttAPWX1GklcE4ULRvyHVn5yil4c6omAnsqi
	vuHJq8ncTZdB1lWcaVsgrIdDAdzlc0TsA7ArsDtlLC+nox6dBJy5zB7Ai0s8szw8QZ1QwSZYjI5
	8I=
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4450675a91.2.1797425749140;
        Wed, 16 Dec 2026 04:55:49 -0800 (PST)
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4450617a91.2.1797425748516;
        Wed, 16 Dec 2026 04:55:48 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm10411348a91.10.2026.12.16.04.55.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:55:48 -0800 (PST)
Message-ID: <ace8a1c1-5c92-4759-b334-4c93f9e70ec8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:25:44 +0530
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible
 for Monaco SA7255P
To: Krzysztof Kozlowski <krzk@kernel.org>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
 <103fce94-a630-4a5e-bf72-0749eaf3f48b@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <103fce94-a630-4a5e-bf72-0749eaf3f48b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7cVTUirAPox5
 V3knFKxsOsXYS1drjZWxZPvKeMACLKF5wgTMFW5Ux/V90nFsS16e4YAGQdSEYfhAIKa2JQHFx2l
 FaHqjz6h0vx1NO1xzkHABz+rBaBcX5rvZBOavg2po0LmXibCJYARveEck5IgnaG0Rao/6nK8R7d
 a+087mwnP0L2HfTRINdYssYuRU3MBz1C2p/+7nx8k9c9FncQoq1tkLFy2JW4hhosZiEwb7yFCbD
 frywu7WztuPBvIrsXfIgSpzKXn6sG5R4ioPDR+11BFAV0NOo4BjKRA2FlrkBMdUk3dRZNy5GND8
 oZxzCHvthDQBUWs/CdyKOBho7GM/ncwkOXGX1BRLRpg1S6mWMV5yRb5lSwLtKU7O6cGZQBENvvV
 Sb79yMCYihbSZhwvr0Ex/eXzwrC/h90bbah4K5Cf4GEJa+q2ZOz1MQonyxNpr9xeOgc4SfhWvhT
 sJbK48MmI1v5LEqDxhQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228a56 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX1BEY3uIjQ/yH
 fnX0wgUyp2mIZ6+vsAv8S3PK2aQ3cJfmM6oSCFtPljj3dKL04DOb2Q5tkPDzlaFVl5dP3QXL4MN
 7+TciyUCPv9XHUJ1kOP1pItj9fljujo=
X-Proofpoint-ORIG-GUID: ZiAbQT47FaA2VQryXOc6Q22DK1cPekXY
X-Proofpoint-GUID: ZiAbQT47FaA2VQryXOc6Q22DK1cPekXY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document SA7255P QUP GENI SPI controller, which is compatible with
>> SA8255P controller.
>>
> 
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
> Best regards,
> Krzysztof

