Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821601;
	b=L6qie1i+XeVUvnk2WnuAg/s4RrPnlwkvPZIK2Ewi89JYREDQCk3RWZOVIxTJNJ5PNJH5
	 BHNW45ej4gw1nCPbET1F4UI4VPf9qjsZ3iNhr2zoY5lYm9KeCvGNgVz+AeVJV+rz/1ntp
	 qv6TiMM/FbrV1dK4JiFHCoylaLVfcdBax/mC/h5e1HTncwTm6lPBrpzjSbvKa/8jXw38P
	 +FC8aW4lkO29nnCU6sgyyo49MYBM3MolhjGSyX6CUocSG6VWrW9k/sevzt0lViz3BzhJR
	 I+JtE2+mUl7g5TtahqC7KWgGq9RDHi3lXjs/Dqm2ZFftkRFz/03MEi1ZVN8zXfyeVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
	b=ww9Kh9Bdk7JsYb2EENTGAwju0OMt5TLHwsxpB3Ez41UypLjS/MypwxJlvpNhBxO3ma9y
	 7PpqkDKjS33vDoLJTMOPa6wc73sgIjopaZ57ifeZd37V4JXpxCOS+7yC92xV8zdp91ECd
	 MT4jSoFNxgbu48mKoxUFhd0YWKXvwvRuOLNjcKC3QJNQ0vJWHQ0Zkcv0Rdd02Nd8ud5L2
	 jFdU5x0KTaWynyF08/4UMNylLR5CfirL1OiyrEm7kyMhKoMqIZianp0ayDGJb7k1Lobq3
	 rsqZNza7PTpYAof12LIJrsdqgWOOyfCvfCNmEHSDofdZQMPp8gjqHc0n+t5/kJ18WVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D8E606A330
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D8E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT5Pd010062
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 13:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=; b=dJruQtNkNhcuU08N
	tFIQCEqIjrlUTTlMnbV4PMB1mBXKogBIfX9uD0hVHDlUJbQeQChgESBkMtRfZUjA
	Ea4b0PIl9UURQblDAKe+l9bHscneYqkGpLhXPGc4Ov2eWPU844ME41mm9mwcsdT+
	L8jpN9ZHwTT6/pvv2aG6Mlj0tTsmCpRAlNJPNrMwvpQehkyV6c+z+H89vqZ98qVn
	RiUb+2DHq7JpzTS19q8dw+Nz38faXC+gRzSRdTsY+Xr0T2+ulUn3ml9Y/sP3S8zh
	T4qgCbJ9l73d0CIQELjPE4S+AFQkzLPc9JCQ+rdYppGaRDQKyt+GkgztgJhgJUZU
	WLvZBg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918j2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 13:06:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso36705137.2
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 05:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821599; x=1797426399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=Hk77mk09W9gMxyxnJFVXwwxYbKjsEqG5UosGjdeeft7/gX8D1uAFJhXwNEG0KCivQH
         p2tqb/lRVmDTq+hGLHtxH2CPDPgGiyFB8XMIyVmTQ2SEeyGuyy7RFg0qOIbGiYNXIIqA
         ptXJ4uOofl46XS6XfOPdZO5pBjGwUBWRr5AFnzEiN2LE2M33ERvQtmssMeda3VQQEB5v
         qfnRuHKDkD/n/BnOGkSdif+qpN3H3+f6s2RtpBzd471uiOmEc39Mn2iGVeSOSxV2Bi5g
         BzmZfhecCdiVr2f9ATOw0Xz1KJahXrNxk+e7bDjtueb4Tj6sNjOBtaOALG9GdgtVn/rR
         RI6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821599; x=1797426399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=SixgaLx51cdoFge3PZdYSJ6EfAOMjhBP5oh+oUVKROHVqP2lDQgbuU5s/XhP3liRJf
         SsbIIF1qD63mQTmAu/TNH+KRlnoqOtTjugjVj/HVH9OA2acXTvIktkzW86YsJ3XIdqPe
         Cs0sUEQx8HSTw/WidQnnCDForb3gZDxgY2tUdYnBWN4ks/5NtJnheVEdgLnjdlET3vhl
         Wy3cegnpGol3Qgc1vMoAQ+ba5DpNz0eXb+/UPoXNJRqUNltP/yjIfaZ2tgGgU+1DgdQL
         8SXPUb1LhK9UHL8bTfDf/sTjH2KbTA5nI9dmAzPhNeK/Wmqu35FFK9VTgGB2AufeAa4c
         eFCw==
X-Forwarded-Encrypted: i=1; AL+hErFZojbacmujbsM9dHgP7Ap4jZKDWT7gJjfMMsK/vGnNkzr/FigTp8BEYNaeGMdByb2/B0qYlzBe+AU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoi9Ji1JslrnC5bvYvD9ZyJ0PWLViswmmf/swAOVWDShfAnzJT
	zFXWOUlJWngICAuzWm6Z3KNpdFWLMbUllYGv/iqW0MLu3gguoOZqg+6S4HhHiMWztrDgDWZ96ly
	zmGWx7rVe5+XSIH1o7vuDzaz8MnRoQHIdvClk6VNFAY70ITjHD5dbQKB6HGEMVag=
X-Gm-Gg: AZFdTZf8YuCM3WcFBj5l2z75107Mh5bH+ru4ikbsDKPmLc8Dxh/RZvr7JGgxrD0Idnh
	IVYX6D+oXxcajl9tJQUvKqGOGbpYSghnegi9rUBCEeYqAI/rTpB2xhbUl7/BnScoJ8PzqaidkSO
	MKZZETgucioXWrSbLCQC2YWQ+A0lFKh4BtjIpHe2lGHMedmGzwgar8Pa0zBGQzKEI6VFREu8/jZ
	mhCrVIDUZ+emx/te+PIaa2+WCvsK4ZrsYPbFFZ7D9qgZn/6kkEPcL67ZumpGzb0jo8UbHAeHZ+a
	5Hoz9CHSNhg494bIra+pECanjfSN3lV3WRDUWVo6l2IegMGajqBDGVmIUp4IwnY15ptSzHLdc9l
	27WRKvbHSU8D/Xdp+Pd0bPnQEbzELbwr3fbzqryzSXH6Qf+7r3jmu8OsTQy5aQ456P5kHHQ==
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331688137.1.1796821599274;
        Wed, 09 Dec 2026 05:06:39 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331643137.1.1796821598756;
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm684922a12.27.2026.12.09.05.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Message-ID: <8655df17-7b5a-4379-ab9e-9dc836a5c34f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:06:36 +0100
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
Subject: Re: [PATCH v2 1/2] spi: geni-qcom: Use dev_err_probe() for firmware
 load failures
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZGVkUFclc11-GfqNTekq5D9a8Y1o9i4F
X-Proofpoint-ORIG-GUID: ZGVkUFclc11-GfqNTekq5D9a8Y1o9i4F
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b195260 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=woKYwErzVfWzmjfpW04A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX8Pnt2XbCvBCO
 xVeIRwqqT+RQ9JNDlXkU8KghEluAn7NonHmIACcpDsR+ipisKItxQ4dTN/oyM8n5qnDwLo761v5
 E2d1kBYA7zOgri+TR1KhO3+k03EyFTk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX5k4iqwYHhJIL
 Lf/C/kDdAtWV6dFBoJ9T8AB9fkVY/Ud7luFWvxlhccmdpNXzE1hTr/1FNmML/egH6A7jC23csXI
 N8+uKWkz7zjHXhpo5rE7SjNP2uS4yk1H521ejFGfoixc8Dx3r9cLBE9sTCF4txGAXZy79RmbWp1
 SqvUKzJnW3V4lgdZ56NmEyZ0KKrjyzdB+MW6nFdIiUI3dk+UUJY4cW1az1CCTQvscCgGQmNNL7n
 rtQ2Lc3tYJQagJc/5CQykp3TELhBmYE7wFpLMcLUq6RT6v5E/kjXEpYi8r72DWtp0ivNTxtCRma
 CANExRRJieZX0+WlXBQcyN6KbgsTr3PLTxTBCq6kLqsFZoWM7Ps9IMffkvr//amYLVA27NvgVc5
 oWk3Egu18hZXN9yPy+pHqcDH3DvZhqR4pfDaNFQ2DklsCzR16DXWOMtpFuMAbYa+c2DhdVQgl8F
 EsTr2Fq8/3ZX8H5THfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

On 12/9/26 11:31 AM, Viken Dadhaniya wrote:
> SPI probe defers while GENI firmware is unavailable. Each retry emits
> the normal-level "spi master firmware load failed" message.
> 
> Use dev_err_probe() for the error path. It records the deferred-probe
> reason while logging -EPROBE_DEFER only at debug level.
> 
> Fixes: 99cf351ee1c4 ("spi: geni-qcom: Load spi qup Firmware from linux side")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
