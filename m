Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047163;
	b=30SB4OREzz+3690EHLfSfG3WRe8TQMJksmVC+6NSu2cA+8xZy1qEDz2RlRuzqL4/JKCB
	 PLH00xUu+XlEJvvgefxrXqZ849mkYx+AOEHIxJTTydUv4SFcC3kDKiR9LkJ/AaCG/MwnQ
	 MoNY+xTtg7sp9cS2WHjA+0EMlKrOl0l63Nqyl61eYCjFgLnB1l+0WhczrWqt4jrpp8hDK
	 I2c+c1YYqq01dZU33DpUo4WGm7u5Qbjm7Y34oY8ceXxnmQ7Nqo8342k57SGB4fhftnidU
	 4CoAhowIHslQktAzj+2FoWos8AxoFV5mfPjcuG+z4nnJX65OUoXh1m+LBRc4cfzApXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047163;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Disclaimer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=;
	b=lmx9CYmXLutfIYAzvarxAKriEmAw3qkRaiBzvETZ+2D+4AW2Ldpge3xKyC2a3PIL7IkH
	 TwaeGEblK+H3zwSUXbB1FdZZreNxxiSkXnalPwsY4BADULavTF+yltgHz4hTMLEcKp1M1
	 sAGYOgGOKaUUg3NB81Tg0iOZ00ks0nLyYfP/qfyfnaipVYbWgtHkiInMKTggllbcZWcZR
	 ySGBBNgCJL5P5mGahrqC+8Jc5HlvT+RcF6sQeYw8ASOmItX1Tyl6gn+8z+U1chXtjrdpI
	 09Q3d6KRmWBUY9+JZzQ9gyGCZZ9hQCZs+2U/+Y5PQ+PODe+5UL2NaJTTOCXvEzPCCdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aOc0aBWh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013042.outbound.protection.outlook.com [40.107.159.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E55606A31C;
	Mon, 30 Nov 2026 13:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E55606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aOc0aBWh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sCgT+Es2DREm81WFT93GVKPFHtU6/CIg30wvedM3vs2Olu1Vasj807mSRPHQCrAIzL4PMPXSNA51Ms2YqsU2TxniY75WxYPM5vXuuorrmxRBjNLIklzqEZewnp3CZvZuVt3R9BBOFVipptd/4i7nE7ZEhHQbeCamWCBBqY/Kel30+Gbc0MiYXDQS0nEu1vzqu4VhaA0KmuPiECP/H9ftqYQErYZNNXSoc0YaMUL3Y0eHnFM6gzBKWLf6q6zigBYxf0VFZjOOgRtfBpw6tPQnymXhu4dvSHmi/nWGuXJxcWqVIQY90YMIzC6tMNvIJbIDSxAGfxWn9j9CjDR4c5Qn1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=;
 b=SiVgdNkpDohna1qIsL1RhIM3hi+lIglbJwH+DK2KtFC41nE47vXLNYk2M7+1qhlTauaGMv+YjsqiaT7aXrweyZUyyLndBHGxlFb50drqXldHTQFSIqfjvUhOUtza0jevyAVxDpawLG1BnHK6KtX4mMR26TIusNwevqVrNb+fH3oh0za7ymTsc13tHi+Pquj0Szdl74f8eNx0YAUrItknIxkehWShEBuqoYc+NKcYvEt/A9OMqjO609LjbVhj36fQtVnF3Y4fPCbUjSoMksXrGDWuc+XTbdRFH/9bvkfPEsK3bqq/98tPDItmI55wSTRJurxTd/LkEzJl/jnZsK8gnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=163.com smtp.mailfrom=foss.st.com; dmarc=fail
 (p=none sp=none pct=100) action=none header.from=foss.st.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=;
 b=aOc0aBWh3Hh7jopeYp4Z29kN3Bv7p4OpGBTKDX0yfc0xjaVYzq5R0Jko/c+SagiB5nUxrrWbRiUA0YxPWo+y+iRdMrHpEAFUWsu/X4w/YknT2BNmzEjZJNBYaroHQjUesGn+LtiPF5DZ/UGmoeb4E7qY4PuNZC8Zqo/Vw/icAOiN/9kkZSx5e77LJlwdqbyuUwNl4gpseTyfkn+LvZHCwB5tKBGYSADbGo3TSJKOtbyzSKJsixTN/mEzKYJiAroQhDAcuMj1t+3q/mmIKxpGaI5ARMWCg8rRPssRLUko+KaS7WSLQ3pcrjXLLjaw5/iS157+yWQYh99GgxPzgS9gvA==
Received: from PAZP264CA0146.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::6)
 by AMCPR10MB992219.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:77d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.7; Mon, 30 Nov
 2026 13:59:18 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:102:1f9:cafe::95) by PAZP264CA0146.outlook.office365.com
 (2603:10a6:102:1f9::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:59:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 13:59:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 15:00:30 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 14:59:11 +0100
Date: Mon, 30 Nov 2026 14:59:04 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Pengpeng Hou <hppiscas@163.com>
CC: <broonie@kernel.org>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>, <linux-spi@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-ID: <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261130124050.73934-1-hppiscas@163.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261130124050.73934-1-hppiscas@163.com>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|AMCPR10MB992219:EE_
X-MS-Office365-Filtering-Correlation-Id: ee240653-501a-4815-6163-08df4eea2021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	e8dx53OtacJ/RyH1P9mm5R9mlw20/KqBK5/Q+mAchWNifdps8jZMm240CmGHgcUDKml1w2NqgpmGODzqkkfcmLb6LVX7fQW2FLLYSFI/4qDye/eyf3OB/OjI5QvMIuF7uTwdBRTwAZlJSgXCjZ21anaJBENesfK5H4nlrIic9CwnZjXEdaZDk/yqaWF7xLZ9FBBLJuQC/Q7AXiwu1Mw6H2GMmUA3K391ErZv022igGHqbTbk1GISSHBvo0fzPb4pS1MfsI64UEAaqICdMiwAMQHKieounq4RE7izVHTo3GU0SUfEbaopS1cDR263Dzqb8DcatdCJacYFiWfrPJtNIr2ETljIiHmwVa6zcgqOcXhKA2GAn48Zq5gHcr+BPedwtSAYliKbGuafM7qfwV8ajomnjFdcgww+5hTSxz04YbIKMXRWbrnMPG8i5ONAtf0LyZJ9HBbamh3gI4PPCNAAXzOfj/gBZysqC0ZETsWU9RdV15iTNZDq50GS6dTX/NYXME4WNktGD8lFPVP1gmurP9Tj/i38FoO0AH8IZL412YxmKx/APT9B5GQLhzq+3YuGjbVPPUZptihT3KIfNbrzckgvG5mDV6A5RBe17IYos/XRBSOtub0UsHf6LOfP72+FjdSf3X+HD9gVscC4jZ3D0fd5j4qmb6VdYsDUDAm6M4Ax2JQ7RisF0IzDI5Q7uSMfy+0HkNZHN+PC00O+c6h5ww==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wObNz5khcuvvj9pAjUawJsrxolwzMGQnKt/wtOiDEEBRH0XN/BPg5RpsfxykZIi4JLIYd9kSTuOTRadqgf6+v6DzbtyCzDpG0iEeWOjJZrllz3/tfwA4eHi5uka5j/X0T322vVET93G+R/B6EiAheGpUR5WfUzNmZUHbSDsRpMDVZGSXbf6z4qKxKoM6iKYOAxaHz7uQKwj70ebU8BUrUVI2kz8bNKI4bRykFdHhBwdnwbR1p+bTOQxxWnk74a/LcB72WJAyT+/Eyjl5FARz/xM6KPPfclwH0+WCJzAtIFU7H0/k/2PSz02p6LVnObrd8SfIXG/osKYxouLFxTmee2QVT3emHn6+hkTQVGxEGd+kfEsNVyRcybfpYQAQYsCn9S6/ELDK1hZpEcUPb0ZwOx8U5dKi6xkMW+Pj92YgwkwMc26fTycbS1DY5Q8y8w6B
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:17.7177
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee240653-501a-4815-6163-08df4eea2021
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR10MB992219

Hi,

thanks for your patch.

On Mon, Nov 30, 2026 at 08:40:50PM +0800, Pengpeng Hou wrote:
> The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
> allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
> a COMPILE_TEST configuration can build the SPI driver without the
> genalloc implementation and fail to link.
> 
> Select GENERIC_ALLOCATOR from SPI_STM32 so the SRAM-buffer path also
> links in supported compile-test configurations.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: d17dd2f1d8a1 ("spi: stm32: use STM32 DMA with STM32 MDMA to enhance DDR use")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/spi/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
> index 49088e5..b22eb37 100644
> --- a/drivers/spi/Kconfig
> +++ b/drivers/spi/Kconfig
> @@ -1141,6 +1141,7 @@ config SPI_STM32
>  	tristate "STMicroelectronics STM32 SPI controller"
>  	depends on ARCH_STM32 || COMPILE_TEST
>  	select SPI_SLAVE
> +	select GENERIC_ALLOCATOR
>  	help
>  	  SPI driver for STMicroelectronics STM32 SoCs.
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain
