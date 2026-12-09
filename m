Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821636;
	b=o0ipd4p3V4VcdVtWcM2VCC5AXEUukDN/HUq16xHxXCf/qgI2Ayp5Dv3Hw97FEiOkxseh
	 b+dOb782/IS0Q4ntxbJ2+aUeqnadZiIHRiv6pAwfRCs7SqYT4fFnd45ws1rg3ndvUrSNj
	 NWb/N38bFmtJj1dy1dKYiNIq1XhoxLAoks3vLY5weo6zFnUDH53Fe/GxxDp5FXuyb8M5C
	 hi9rNgsa2YyLAxKa5TcTdiKCuQklxFXQN8Esc9211pTUfwx/CEVUOK6b+d09aSdqixsxv
	 oCe56ZuVkSCLTsFkjKm3gA4AOoP0tUYBj5N9oS8BIZtZclaBztS+/hc2IjSw1JttN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
	b=flHCSJOeCSrnNrj56E05rSPeRY7eQWPci/WYpkQGFic/F8kPQzadDg+0FLNrD7CZYTNc
	 c/e5N28ixRs2kUGhEvl9fcANabDP+m2FMO8rm0/SzdRMGFv4O3amyBrsyTwmi5dhgyqeW
	 zw5aj/M9VEttitMa7W3eZS1KTnwX/mNFjcM71xoj3G/T/mNMtjCPL2puJY9U0DQRXSVxG
	 l8uYiH8PWgpJubuutJHBABGQNXXwQX69W1cIfACwL5Dr56aYtIlkYpOXZNhGEEH8tNEUL
	 dwDbN6t5ZqZsr7htm2+WmrmsYrKt2TCmsHnqLffrThaH3maW7rk5CsPAIoyhKJxQNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A946606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A946606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASk1Z1101043
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 13:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=; b=UFXUuC5NgSgATw82
	hU+rmDQFSdU4Dogz/Fu2GYGbG32IanFaHIS1cVH9gE88b00vD5If4WhvWG/6VWzw
	8kycMq25K22FbCc8WVlNX5pHBgvOvm/wuqSKTqQCDADZQJnqULBUm1arOy7Jt0El
	MgLae9JLl3X4yByEO+hLSmCefN7nXmErpMpgqbSfLUrW+IWqRlkXgNd9iX6hD4Am
	94MZWKYBy/YWDbThFhYmQOGfL3N0gUzGbURGW3iOoS81YbmVBljS6gJiLVuZX3SK
	7aIOspqoN60/zU89CO2MfvGs/sXjPqiFJgj60dX9wFjusr70Ty9BqfTFY7bsCn4c
	4Skwww==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93e58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 13:07:14 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso15657137.1
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821634; x=1797426434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=MxvA5KSbdA43Coqjn102xorVDJTnlRgNny31DVYQ9CSETx1mJvFaVjFzA07eDi4Umy
         VdsAdHzHsDovZnTmEe+wVIjLoNBIQfNlP1mEekNIG7uAt4LbxUyQOsnBuspMNmjHPqdc
         qi5MS9diVXwEPhNum+AhO2IJ7hOIlCoDc4axyKeOdikoRTwOf3gCOIza0cA+VhVegpzJ
         7Usky1jnwQRyZjVYmKSKOb3QcRWMkSfJOqbZ0V3HfdRCOrjwZWSFLDrdQq1kpbopoe3C
         ub7Sc+IofiOzBlCAtR4PvX+XrnNPwTszlMRw0sUrhWKPWxvo8gcDDGpdZRlQkSOSv7b6
         G87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821634; x=1797426434;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=tneGQO7R/iJC0RgeqilPHsv7+3L4inGVNHKUHNy7KKkaFRIRZa7sRY6lvMNPPT8fNK
         IAivWaDQdFd6XS53ucAUXjvBlRvR01k9D8sf1fChu6K/F786X1BPLasxk/FBbEtfBiqb
         CUYFJSm38/UV+Lvt/yBqoXgNx90tsAoK4/wOsljuJdFBCBSU3+DAIt5pSXzo5rtOt0Ix
         kFE7/x/czO9tnQeMvo/eNzoQ3BI2qIydEwRpp6CxjvCJdcxxehM05YZwnw6Fo45IqB8h
         R70M9QIMe+YpFejxbXlxj14mLlHfAZQCIwhMGzYoSlHY6ThkkttfGapgOaX/UqTy/l6y
         d9CA==
X-Forwarded-Encrypted: i=1; AL+hErEpdyceU5uxqCTZhnxbLREYUnvKZMpjNP0Jn5HSKjbvD++RB3EYVOuc2I+Xy58wlyUBYPp+Qyxcfmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPU9mwwTisw5LIs2F6QdordR9d8CqYupj33WuLZIhKoZ31zTZ8
	IRKxcv3tGJLDNYZKNMONyOls0xmgx+KPYqmfWu6qr92IAkvNez+NlQqR89GLPuG37ogjux4lmpX
	Kn0cY+EvDQoucXge5OQAV1LiF4KVNMKjPuobULZ49G8xQZV0qQJ6ne3/ZodPenqc=
X-Gm-Gg: AZFdTZfxjqjxFyi9bg8VYCD1cU7Evut9X7H2NswSpXS2vn5zIE9lic+75WbhPH9IlP0
	xsRXsnRbyLNukdMDb1mMNQHxhAN7aCS9k95jvUjCA+wnsI0PsOX7p89wkmxe6MexpXme+zhQEAv
	29CfGd73xSSG9Et6HsZ2iIkdrsijjr1vEmTozY5IvIkvzN0RtNU6ujTiKtjrwTjoqUYxl+k8CnC
	LTw0qCu1GooD+eu5Kt2SVu5MEoD274JmNqjBGp++wooe2cEQ4CtF2K9npqzIS27uE8FrL9fj9Bn
	rB0F2CJUySX35S/6rNd8Y0xZTz6DtIcLYBmtB6mzsX20oY2maxtsYEAg3agQeDfi80dzhk1mYob
	LBeKBj+JfREX778EdWN0wbi+6vaiwFbLS1T+LK202sw/Cl84FrMbSBBD1XxF2O3DqBSooDA==
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298117e0c.2.1796821634279;
        Wed, 09 Dec 2026 05:07:14 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298068e0c.2.1796821633823;
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98e83sm75659966b.81.2026.12.09.05.07.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Message-ID: <10e35f12-e353-43e4-a9b4-bdd9ff157ee5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:07:11 +0100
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
Subject: Re: [PATCH v2 2/2] soc: qcom: geni-se: Silence firmware load warnings
 during probe
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b195282 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-QKQHb-WBKOfA2tGukgA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXyWIRBRPsUKfI
 trEtKqmmCVsveELC8/qGZADbgy2xxgXlJ+BMU4ztr58wtPMrtaO9g3HlFk4hhcHrxjmoHcLQ11z
 8UL+cyyGinvMS51aOVrKpIPLGEOP9nhPIit9TyBCoPPRi3s/gtrIIEN8lgUEpbJ268RRFeeOj7I
 xxJ7dqeRW0Mh0BVgQE3FjSN4I5luYfQt8POIteJBIv3RvamLELrpY92F0kJ5hKGqGVODzdazxMH
 2nEoLxl3ayl5C/XZCy+36W84W4sonyMAT0pGXpmv6tG9/ekajNddzO07dmEBGHu2Kjvg9ygGRGs
 UqwNupuXSMhYqGi/3aSmFx6MNicLL/hKa/yk/NBEus9JZKs1Wj0RberGlhMC5s2eV3FgXkupTOz
 mDxNT41q95Y7R0wNNSe+Hlilm+U2IygQERjbH/sgqF3q+yZZqXb++S8q+1OMu4mQTDoWLB1qZd8
 v7iJk1Bc8n1ZSh/5XGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX+oqBm0XA5SH6
 rSlorYtgXlawmpiq3d4O7POWTzvrbswH8Nox3ilhkIzJXh/wrpv/183VL57fz2OiK1ekI6sbPUH
 ihxjcscsTIDTVWzLm6NO5QBZl9xbDiw=
X-Proofpoint-ORIG-GUID: IUpGpgMMEkaoVGAcCEkhgZowdySdioCa
X-Proofpoint-GUID: IUpGpgMMEkaoVGAcCEkhgZowdySdioCa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

On 12/9/26 11:31 AM, Viken Dadhaniya wrote:
> GENI serial engines are deferred when their firmware is not yet available.
> The firmware loader emits a warning for the expected -ENOENT result on
> every probe attempt.
> 
> Use firmware_request_nowarn() to suppress those loader warnings. A
> missing firmware image still returns -EPROBE_DEFER, allowing probe retry.
> 
> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
