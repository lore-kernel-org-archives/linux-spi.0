Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260986;
	b=2x8dmbRwieHLoYrTHaGW/MY5HVqTP/SKAMEt96OB11yXN3f4qNaVPeR5FQ2uBGf/NQZh
	 GGD6z8RKKyEeeZdvypge6rsDXraIKzwU8yRVxkMNjwc/9cpoFox8/e6014MTTNjwwfvHT
	 4R5IZoDWH5dDIKALipgr2KsQw7cEEisxeHPnP+YODrVi7WPcYtVUKQprFcHabw+LdkNm0
	 sKPIR+FmanvhEPxtYZed1ZOb+znZxor8ekPOafi6kXbrdFG7RoSUXwQtgVAUZ8ANaSXP9
	 Rbewvxgf7fGFkRuj9EClYv9PIWfdoMi20qrpKwL8rt9NXuZ9qwY1kX8PPRhrD+ShTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9A5kWNV2fWT/hiiMLkF3kMdB4pi51QxONQr9ztRfls=;
	b=0263IeYJFbCbZVwDbwVhR4y7t8Nkyy23Bg36CASPyRhgKj8gF8g+tu/v/UbjzASsrvAV
	 NCO2mmxZeAuEEHzSYSvyo7yI7I8EP0Yi7ApnEZ8+RpyzYN9UZRx9fI2lpa398xok5xb5a
	 uYeBc9uCB2NYs0gU2eKdgfaZlaeFDVLjalpsMbZ2sL/cJhOCj5Y2jMaLxI0ZjEWvOpmBV
	 iqWCfrwBt4z/z5cRakH6PJe51Wuyq6MSDBX0+bZ6wEdd0TxGe0cQZD2sBiRa24dYlbpBk
	 bBxJis5PyFb5mkXD84Z/U8SxJVozoQZ23NbrfX6jkrAFT1SNTmRw9gHmAtK9HcHOVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwUTg3NN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4oC1HZR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4742D606A32F
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4742D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwUTg3NN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4oC1HZR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrc53671825
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 15:09:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9A5kWNV2fWT/hiiMLkF3kMdB4pi51QxONQr9ztRfls=; b=dwUTg3NNpPm+E6NE
	QbNNeWq9/UjcyKEv9sV5CzVla/YlYWwUd/OFE7itTB1A4ahYdm6lISNDR/daB65X
	Gdi+ty3WgmACS7S6nSf4Syl7+4TbvIJVYYGXsFd6TAFWcfp70nunUHGAAuduyCJU
	C+2/tEXXkNEFq9Vnn7gtfmhDr+8JaY6GGBngIwxcEup55rkyvMs7N8SBiLAMrb8U
	YF2ffbi0u6FPYJel+cFxvpIzGsIllfbWf8qsXhhEEktMqLOqZQZrIvJ5L0o94j2F
	lgnDjdqOeGPZvCTeB0JImVvsqR+jyIbdCsxZR6tWMes1D5DjMFcy4rC9ZsZ92tKV
	jtP5kw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krwxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 15:09:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso36167045ad.3
        for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 07:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260983; x=1797865783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9A5kWNV2fWT/hiiMLkF3kMdB4pi51QxONQr9ztRfls=;
        b=Q4oC1HZRWkMd2JY4C+z2N12Fd/fLwTOa1S8oHDAnZUpLU6YypFYmUHMh1FCmmE8qk8
         ey+XWKH70b5YwCBbdaWspBztBK8QwDhfoxkGGcSSxBu7c11Feu2JxLlNTrPEKAzVYxtp
         Bu4I6zCVJRYNgIkhlxYUYER8xKFro4nZdXRElGWawyM5Pc4CElr2rNcE0MP6xlO73p/C
         1zlGqkluOzKvjqEUaIynN8EBTNGMmbNW3Go1sTPqMxGmn/3vwesaTffTMNnmB04eDZpz
         wVxeQBe8XJuzEQNCgU8tZIgPlyQBhEGpmPiOxHTWHkYJWT5Ds0Tc7Yp+tkk92DkbubhW
         jCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260983; x=1797865783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9A5kWNV2fWT/hiiMLkF3kMdB4pi51QxONQr9ztRfls=;
        b=TsvQHOI40+2NWAVUbQBGnbJvac/wT0uLjcOWJ1hrqo/Uf8pn2LloD8lzt/9IbXs3ZC
         2ToI4PCVcogO/Kxo+XvClcCBBE94JkQ355JRRV4t1jdrNkD1FTdX/K/OFeAm9pMEAbgx
         CSSk7VvHLIQqGnCo+hCPC42gFFiusp3fQsVxy03qi9C3KsH5wMhi8TqINNOQf4vbZIM4
         tCeqg5DINbWRn2dqjsvyXDrRBK1owxmvY+pXLA2tezJ3qt0D6SI6trgySol5CT6SQAsU
         GGy1wKnkp8/1CbsUw58m9kE7IJMjorvrgVYKrq+o5B1bwP+JxdwzSvzMMfEkrLCNsgcn
         iOwg==
X-Forwarded-Encrypted: i=1; AL+hErGYpO2FXQ4qaw7ChFax2JBRCMj3tqqCAnAU0+tmxeJLB67uLL+dwKz65bCE+2BvMTB+JdxX016VO0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJAcWdW4JFKWxDqeZbYp+Ce3RS5a8brOQisQ/RvxsaBr0ZtsF3
	XjUVEfwSXldTCqshpGT7aaOId2DMpVMyOPdlHmryxgwxGNO6de6aNCgre/mUlw7firQM4TLINB/
	e5ROeGSmqNoaktEogs00GtKmftrTKEJJu6v/+T/Q3f0LtSNj9lJ6uwzku8doiwrc=
X-Gm-Gg: AZFdTZebj2r2Hm8eQBle9XRNbK16hptxywBrBZQMCbhZUXmhR2lyQ7oRzweQSu+mKDu
	iHLskcpv9KX+QtJnvHrFLU4i3XNIrOR0rq/Je60LQURJxPNTxq/e/9vQBAzAHkt8vy5Ei8YL7cP
	zbt9yYx31tCr1SMNkHKYFYM19cIUuItP8lSUiC7l21hng68qn1Jl6Fna+KsYdfbdO94CAiustXe
	cNNUDzPP8fkyKI2iWT4oa2cYW7gFez/swEoR27oRurg5d7zgYHYaZ2Up1i2wXyRWX8m+JqYdrdK
	0NlrJXUZ8zMYYH2Xn5yvQMAPGu/IOY1h61bkFX2Qz82JHRkWGc0UZyZrOFEyI25+TUiuaO8EgJE
	ucMqRUqxaYtcadSkDPCMA7eJilgExK6lsWGlU5WFZS9MGAR3cxHE9I71tscuJPVLyW7QvIuUFx0
	vaxzX125tmiIb3GSTcTftm1zgU+XSg0Xb+N+iIG20oBHmvBg6J8le4ebXyVPb3
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr56650635ad.39.1797260982725;
        Mon, 14 Dec 2026 07:09:42 -0800 (PST)
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr56650185ad.39.1797260982121;
        Mon, 14 Dec 2026 07:09:42 -0800 (PST)
Received: from [192.168.1.66] (10-35-238-49.southernonline.net. [49.238.35.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e1fesm4455449a12.2.2026.12.14.07.09.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:09:41 -0800 (PST)
Message-ID: <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:39:34 +0530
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
Subject: Re: [PATCH v2 5/6] dmaengine: qcom: gpi: Add QSPI protocol support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
Content-Language: en-US
From: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
In-Reply-To: <axHjkp-QKQvKCfX8@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX8Llw7XiCKn3y
 Qx9lgR6tB0RggkB75Hty/J4lvr3ZXIF7aYN08dti9pS05eQFeRtm23JagnjKSfiYYXHI4udLOfd
 7465Vd0vaqlxC/8ZGZL6+e541GXvbjia3T37J8naYJDtE7nUQFpL63A5eJZiKDxvM5dhP8jw50Y
 2vEWBju9WL8x6bx/4epAIhJmCDFRR0KZ6IlYvWyceHPsTp/pnHANOoWp5jGDNXwspPFoMxPiXRU
 T7oAA0vKFaPHz3uumPsRFAxcEArNs3egaxTZdqNUacLNO/4dXsGiEeUQoddBgMo4kKQ31so1bt0
 d3CzTV3y91sOLPXRombmcR7UodPq7rpsDv77oqWTadktw+KD7J3aFKTp0h87vASGxE/+3xD+Dh0
 l0vZAciVZTZvCDU5ZxWMjax+Ea2HkSo2a8cgET62+0wvsWKyIJXOWBznzUnoXeUZKK4e5ISTD1U
 IzZ3pWGqwL52PuqQejw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2006b8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=7VhZEwCptKl/ZUI7E4EItQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=oIOO3S7wfnKdXIEL7ekA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 1vmd3KcB6-TNQMsKS8QYUG-7IOJ1PgZO
X-Proofpoint-ORIG-GUID: 1vmd3KcB6-TNQMsKS8QYUG-7IOJ1PgZO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2ZgHnd2QqxpO
 CP+hjUplDaNRXMBOyRZpTEmtn+XuYuMuoPssC8gPLLPBHo2ch66KdJA3RUvgR9IQ7uhJ0bqwDVL
 8UtvorbGyWGfPskqUbo0Jr9scEG4T38=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060



On 12/4/2026 3:18 AM, Frank Li wrote:
> On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
>> QSPI reuses the SPI TRE format but requires protocol-specific handling
>> for GO TRE fragmentation, transfer mode selection and dummy cycles.
>>
>> Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
>> encoding 9 when programming the channel's SCRATCH_0 register. Retain
>> the DT identifier for protocol-specific driver operations and leave
>> the existing SPI, UART and I2C hardware mappings unchanged.
>>
>> Add QSPI support to the SPI TRE generation path and extend
>> gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
>> dummy cycles in CONFIG0 and select the QSPI GO format for single,
>> dual and quad SDR transfers, preserving the existing SPI encoding.
>>
>> Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
>> transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
>> commands so clients can wait for both DMA completions.
>>
>> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
>> ---
>>   drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
>>   drivers/spi/spi-geni-qcom.c      |  1 -
>>   include/linux/dma/qcom-gpi-dma.h |  6 ++++++
>>   3 files changed, 32 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
>> index f2a2f653cc0b..59d9a393120e 100644
>> --- a/drivers/dma/qcom/gpi.c
>> +++ b/drivers/dma/qcom/gpi.c
>> @@ -36,6 +36,7 @@
>>   #define TRE_SPI_C0_CS		BIT(11)
>>   #define TRE_SPI_C0_CPHA		BIT(12)
>>   #define TRE_SPI_C0_CPOL		BIT(13)
>> +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
>>   #define TRE_SPI_C0_TX_PACK	BIT(24)
>>   #define TRE_SPI_C0_RX_PACK	BIT(25)
>>
>> @@ -48,6 +49,10 @@
>>   #define TRE_SPI_GO_CS		GENMASK(10, 8)
>>   #define TRE_SPI_GO_FRAG		BIT(26)
>>
>> +/* QSPI GO WD0 */
>> +#define TRE_QSPI_GO_FRAG	BIT(22)
>> +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
>> +
>>   /* GO WD2 */
>>   #define TRE_RX_LEN		GENMASK(23, 0)
>>
>> @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
>>   #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
>>
>>   /* Scratch registers */
>> +#define GPI_QSPI_PROTOCOL_ID		9
>>   #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
>>   #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
>>   #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
>> @@ -482,7 +488,7 @@ struct gchan {
>>   	struct virt_dma_chan vc;
>>   	u32 chid;
>>   	u32 seid;
>> -	u32 protocol;
>> +	u32 protocol; /* DT client protocol identifier */
>>   	struct gpii *gpii;
>>   	enum gpi_ch_state ch_state;
>>   	enum gpi_pm_state pm_state;
>> @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>   	u32 id = gpii->gpii_id;
>>   	u32 chid = chan->chid;
>>   	u32 pair_chid = !chid;
>> +	u32 protocol = chan->protocol;
>>
>>   	if (send_alloc_cmd) {
>>   		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
>> @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>   		}
>>   	}
>>
>> +	/* Translate the DT client identifier to the hardware protocol encoding. */
>> +	if (protocol == QCOM_GPI_QSPI)
>> +		protocol = GPI_QSPI_PROTOCOL_ID;
>> +
>>   	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
>>   		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
>>   	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
>> @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>   	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
>>   		      upper_32_bits(ring->phys_addr));
>>   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
>> -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
>> +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
>>   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
>>   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
>>   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
>> @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>   		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
>>   		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
>>   		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
>> +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
>>   		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
>>   		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
> 
> I can't understand why need put these control dwords in dma engine drivers.
> Suppose it should be prepare at slave side, then pass these information
> at prep_sg or other dma APIs.
> 
> A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> 
> These implement is also many years ago.
> 
> May use struct dma_slave_config's void *peripheral_config;
> 
> Then use new API dmaengine_prep_config_sg(), which combine config and prep.
> 
> Frank
Hi Frank,

The GENI SPI driver already supplies the peripheral settings through 
dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle 
setting to that existing interface.
GPI hardware consumes these settings through CONFIG0 TREs, so their 
hardware-specific encoding remains in the GPI driver.
Converting to dmaengine_prep_config_sg() would also affect the existing 
SPI path, rather than only QSPI. It may be better to handle that 
conversion as a separate patch. Would extending the existing interface 
be acceptable for this series?

Regards,
JyothiKumar
> 
>>
>> @@ -1745,7 +1757,12 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>   		tre = &desc->tre[tre_idx];
>>   		tre_idx++;
>>
>> -		tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_SPI_GO_FRAG);
>> +		if (chan->protocol == QCOM_GPI_QSPI) {
>> +			tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_QSPI_GO_FRAG);
>> +			tre->dword[0] |= u32_encode_bits(spi->qspi_mode, TRE_QSPI_GO_MODE);
>> +		} else {
>> +			tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_SPI_GO_FRAG);
>> +		}
>>   		tre->dword[0] |= u32_encode_bits(spi->cs, TRE_SPI_GO_CS);
>>   		tre->dword[0] |= u32_encode_bits(spi->cmd, TRE_SPI_GO_CMD);
>>
>> @@ -1759,7 +1776,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>   			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_LINK);
>>   		} else if (spi->cmd == SPI_TX) {
>>   			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_CHAIN);
>> -		} else { /* SPI_DUPLEX */
>> +		} else { /* SPI_DUPLEX or SPI_TX_RX */
>>   			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_CHAIN);
>>   			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_LINK);
>>   		}
>> @@ -1792,7 +1809,10 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>   		tre->dword[3] = u32_encode_bits(TRE_TYPE_DMA, TRE_FLAGS_TYPE);
>>   	}
>>
>> -	tre->dword[3] |= u32_encode_bits(direction == DMA_MEM_TO_DEV,
>> +	/* QSPI TX-then-RX commands need a separate RX completion event. */
>> +	tre->dword[3] |= u32_encode_bits(direction == DMA_MEM_TO_DEV ||
>> +					 (chan->protocol == QCOM_GPI_QSPI &&
>> +					  spi->cmd == SPI_TX_RX),
>>   					 TRE_FLAGS_IEOT);
>>
>>   	for (i = 0; i < tre_idx; i++)
>> @@ -1850,7 +1870,7 @@ gpi_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
>>   		return NULL;
>>
>>   	/* create TREs for xfer */
>> -	if (gchan->protocol == QCOM_GPI_SPI) {
>> +	if (gchan->protocol == QCOM_GPI_SPI || gchan->protocol == QCOM_GPI_QSPI) {
>>   		i = gpi_create_spi_tre(gchan, gpi_desc, sgl, direction);
>>   	} else if (gchan->protocol == QCOM_GPI_I2C) {
>>   		i = gpi_create_i2c_tre(gchan, gpi_desc, sgl, direction, flags);
>> diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
>> index 0a15e75051d8..631908522957 100644
>> --- a/drivers/spi/spi-geni-qcom.c
>> +++ b/drivers/spi/spi-geni-qcom.c
>> @@ -69,7 +69,6 @@
>>   /* M_CMD OP codes for SPI */
>>   #define SPI_TX_ONLY		1
>>   #define SPI_RX_ONLY		2
>> -#define SPI_TX_RX		7
>>   #define SPI_CS_ASSERT		8
>>   #define SPI_CS_DEASSERT		9
>>   #define SPI_SCK_ONLY		10
>> diff --git a/include/linux/dma/qcom-gpi-dma.h b/include/linux/dma/qcom-gpi-dma.h
>> index 332be28427e4..d2d659a075f9 100644
>> --- a/include/linux/dma/qcom-gpi-dma.h
>> +++ b/include/linux/dma/qcom-gpi-dma.h
>> @@ -11,11 +11,13 @@
>>    * @SPI_TX: SPI peripheral TX command
>>    * @SPI_RX: SPI peripheral RX command
>>    * @SPI_DUPLEX: SPI peripheral Duplex command
>> + * @SPI_TX_RX: SPI peripheral Tx-then-Rx command (QSPI read transactions)
>>    */
>>   enum spi_transfer_cmd {
>>   	SPI_TX = 1,
>>   	SPI_RX,
>>   	SPI_DUPLEX,
>> +	SPI_TX_RX = 7,
>>   };
>>
>>   /**
>> @@ -33,6 +35,8 @@ enum spi_transfer_cmd {
>>    * @cs: chip select toggle
>>    * @set_config: set peripheral config
>>    * @rx_len: receive length for buffer
>> + * @dummy_cycles: number of dummy clock cycles for a QSPI transfer
>> + * @qspi_mode: QSPI bus-width/SDR-DDR mode for the GO TRE
>>    */
>>   struct gpi_spi_config {
>>   	u8 set_config;
>> @@ -43,10 +47,12 @@ struct gpi_spi_config {
>>   	u8 word_len;
>>   	u8 fragmentation;
>>   	u8 cs;
>> +	u8 dummy_cycles;
>>   	u32 clk_div;
>>   	u32 clk_src;
>>   	enum spi_transfer_cmd cmd;
>>   	u32 rx_len;
>> +	u16 qspi_mode;
>>   };
>>
>>   enum i2c_op {
>>
>> --
>> 2.34.1
>>

