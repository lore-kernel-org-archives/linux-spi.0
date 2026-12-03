Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334498;
	b=g78P3/sEkGj/rZ4XxoIXlw9JPtthxlLtsGkK7geYfKwAUZvuH6wd7XStz2hDUr95xY2S
	 Bxo3HJLxr1ZvxXC+2pQYJjwuxsxU0Q7IVNlpKshg6cp+54xz5EchR+zJp+s4ocnTENyK9
	 y5IrDOW4DDq+dtHAQCRpEZFCWY420KLTDKFP4lTukoxSDKBq6aO9sxt2ENlkkV1dyhlc+
	 ZBA2CA0BF5BzeDlhu0K4DSHsZm39XiU/s66nEppP7Gsje7836hdIPtZp5oAn5UPD60QXU
	 k3mQNkr0z5i4Lpb8EtocEiCAuNWL3BlfcMWkxMsx7+iQl6S66/36hI/CvhmgIWu/pPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334498;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MhN1/cEI1/5Fwl6CCm3AQQM0jWDcSfSmjLsOt3DzM50=;
	b=nxxM2/je9n/cKKsDu+orym/gZK6WroaPPVCaGwwLKGR4juOnCsoWW/lReuSxT3n40VQz
	 A/J0uT2y9/22RatWsMQ1g9SsWSlRj4GvXhN9s0UMiSEJQnx/QO+FNOKC/Oq8Gr40d+Xf7
	 R+51kohPVyyIjxawgFi0csY6VvKhNNisj4joXKRpvWWd5kbwP1vXfRGDkMxfA8rPu6+Um
	 2sHv17SHGAfcGH5lreT2GZGRRjUNQIzSnlXQlOHbWLEVEIOISlonpCgT1TqPQRYdQeXtO
	 2YZw7tzkN6FFNR5hY84mkcMI+WOIOPp30FS2JtkzkG+Ez8iLYqjm54NAvR5V5RIQB/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0AC94lV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.55
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011055.outbound.protection.outlook.com [40.107.130.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C15D606A322;
	Thu,  3 Dec 2026 21:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C15D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0AC94lV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaR9AJEVraFoupm7uycQkACfiW+HxauL/Db9M87SVkoErcmCb7DGREk/ChOxnhsNAz8lLdh0BkYUVz+FNbJ9qmGIoLJBIgZqYWd2UogPOdZwx9tEAudoZHzYUltOZA7Y/IY8iwsrBDGSJYXpCZCM1TelbBzr0nCvd1eqfSM03vX+JwAYBYYlBe78ytBPDbTCl8Uc7p8rcT20qszBBE3fgNf0fEDJ5EnUJHB9FKXV3BonwZi+46nHf1xg0RvFJ6BEmm/0TpvQPapSxlFWSXkB23W3xALCu8uVDzYebv19ce+d/qjyJrN437yTttkFFmmoB3uqSUfiXt/+coI1oZ1XCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MhN1/cEI1/5Fwl6CCm3AQQM0jWDcSfSmjLsOt3DzM50=;
 b=ATS9VmwxrQrwUYFCQm9XhxbDaVIEIRB6lRmLs1UYnckkKYnPU8RmoKaLCeOKESyRG3dnEQfQ3nE5/bgNsNHhIPGXL7VRMxYaFYiHIlhCN9wzd3ZxkKidX0uZHOy/eegKpJ+Cvdyj7uLwqzko3IMbQYTOgZLUyrV2Ozs581OGSfa7A/jCbsYLf8AsWo4ldfrSaMfnGFlXRfgIBmSh8kqmUMbpf2Honfi0kOGABPBGAgn7NXg7SjVuR908qWAVImPoBruxCz8x2PjzQle1/r87lOR88wIJj3AYEMw7Se0c8LqhD13CO71EMwspujq/OIAMnW9kH85hy4GPgm/ptCv86w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MhN1/cEI1/5Fwl6CCm3AQQM0jWDcSfSmjLsOt3DzM50=;
 b=A0AC94lVUgX0j2aBQ5uScYuqwLHGNhyehzLsHDFkcjR4xeS0FGM0QebsS9sKv58z2tOT3exWYJUZg6lBFfmpK4/e+3DutFlBmSZjPgo5SpeOkPYYA4RfCdXW9GTGThUzA3f9ZcQYqCrx7i6hBP/219aPFFBVXMQjcp1Ul9CTMZRj0V/JHUjDMwnn/7N2Lk6Lb8tckAPIyMm0q4Mx1vCE2i/6laqRIQ/3ArY1sqDyPqbVsZcJUG8mNM3FOZdvxys7I8j0mDAEnQW5Dyo7hUOJajsFJar0tQGrXVf+5KZujaGWahHb2f9yAWDTMTy1WlKHkgFZ4UuKPfZ4fS3PjZZLPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11482.eurprd04.prod.outlook.com (2603:10a6:800:2c9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 21:48:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:48:14 +0000
Date: Thu, 3 Dec 2026 15:48:02 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-spi@vger.kernel.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 5/6] dmaengine: qcom: gpi: Add QSPI protocol support
Message-ID: <axHjkp-QKQvKCfX8@SMW015318>
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
X-ClientProxiedBy: PH7PR10CA0013.namprd10.prod.outlook.com
 (2603:10b6:510:23d::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11482:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c3622c6-3154-47fb-5828-08df518721b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|4143699003|6133799003|11063799006|22082099003|18002099003|3023799007|261026130827099003|10067099003|261022113327099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021135927099003|261009223027099003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261021130227099003;
X-Microsoft-Antispam-Message-Info:
	z2EcQ5cLLFHdT2hAGM/lVJBYZ5pEO7cGKicdDzsMNO3km9qDo/DekqvaoRATC6ofWQq5k2MvEcvXYHZV5Kn0x4IQ18uWni5VjbX4MXUdiarXCfJgKowYc5VszB1E3YEe+5uxD6ngoYA7Di11ngIZiaFCFJ7KJ3Vfe9Gc15cYFzc2dVr7o4f0vjIiDhuveMAvU+incqGPscGn9vm4Tg5RHUZVt7o59Hl/3C8kNyHvxHgHTlF4UpTpaXEPV5E5T3t126iI5gjKIEqKYqwy9BjpIaedPgdErWWsHbdDAwxWmnSoSbU/8Xn8Rb1crIzyPmm0axQIyYLYfEEuUSoz+vGWO0XlcQXjhhIusBMx5EedvuXj4An/zbRSZQAoAl+ksmeR0zkAt6nlVxU2gyq45oPSwUGnu7cDyC1cUeEU9pegoxoBIeJ2ROx2L75BJEXOV1pIXXaDxPMFNlQoE1joX6h4ZGSP6ePhtXHE8b0SmuMxNhVylr90ScLcD+dN8WA+6jlN7v02MzAdrbSjoT2Cmwa10A8+TnoxLNdul/uF9Bi9R5y3bpqHyHjQIYwZesyYLHzJjHLH+SIAg6GeXLkqA8zyaJXxvJykwbXnrjAK4fm8Tu0fXbUyax86D/3Y1AccL0Sv/zqtEGE6h+TgWKq35V+m1ymOoJP0BqSwVj5J9V0EG9M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(4143699003)(6133799003)(11063799006)(22082099003)(18002099003)(3023799007)(261026130827099003)(10067099003)(261022113327099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261009223027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261021130227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8RnFWUYs/TL4soFfaGN4VKykX84TkHKbrW0cka3V38ZfsOOA2YTbwjsjohwq?=
 =?us-ascii?Q?t/DyEOEG/FLDmn/mb4+kF7RuSPqcXUGdo2+h9aCBP1KQFBSpwlovM9x0C2Fj?=
 =?us-ascii?Q?kIcQ978mOywFnrm5go3zZffKQhDOIr55E6L3r7c0wF6Kj1/ugJGIlAxcHxM/?=
 =?us-ascii?Q?JSo2b8+XCqdTZqgTWztYsf9zELutkcnPTMyD7kVJoUvyuYRfwr16Lh1u3qCX?=
 =?us-ascii?Q?NVfx9TR2hCQy5znFNoDslFahBquOUqwXCWyQnyviNCg2YVm2cQcG4DyRD3zL?=
 =?us-ascii?Q?GE1qEnT9+RHqG6wcUa2AlVin/jqG1faRebwS8FxoXaCgZWi9WSrHd0JeK5lc?=
 =?us-ascii?Q?3j9Hf+xpus3l6lkia7SOr3AuNcp8GXFcPk65Li0UuBqGWJA2CTLevfiKpTwZ?=
 =?us-ascii?Q?N1LZFCzKsTL41GooXFpwOLI5XwMcpAvX9Vh13dDYfgG+YFY2X3EtKbjqkKq8?=
 =?us-ascii?Q?eUTosPtFMfqjKzXvQJglu2KtpLH1SdpY9KX2n6RUtfK3FHss2cQ9HadrWTcC?=
 =?us-ascii?Q?IL0AtfZMLYX9uIxr7MbWN/Be0dq5EULV7ulH1mt96zMkT8e8yro1cDnYbglQ?=
 =?us-ascii?Q?IEAgHGXscgsjDvLMXTKpXrmIPqp5iJEAPluO4nXHTPbPpV8fH1/eijRXrkmA?=
 =?us-ascii?Q?hIQNIS5/mdR031Tn+OH1batXR5TwUZq9mUDRh55jR0u2r78xh1J/kG59Huch?=
 =?us-ascii?Q?/IQ+sjPVaGn+RoAqGQ//5+BREUc7iCaTw9eYCgBadQEX/6GkGxozLjoKIPUF?=
 =?us-ascii?Q?dhyvyajQ3lyvR+ctK6+LdJhuk3PHcSPm5MxgzGIzcrWorq8NYht0GShlJdqX?=
 =?us-ascii?Q?h9FOIz+awISuitatMC9YIA8nUn5U7pRgxkUER+amGE1qmDTRFDSSW6EoVoKB?=
 =?us-ascii?Q?73F/yTvEnNHzsbB0HdXSncztsllsUT6FrkUz5di1+mRoHrUibmi/naPsYhXC?=
 =?us-ascii?Q?b7sZrxxOPGoFVqiI05pkZH+d0AOlrhxY4JBZr01BmO7dXFCsKNM7zFgIRlXi?=
 =?us-ascii?Q?gHKht9daaX52F+kZCxv2H5l9ZXUPCgyWrRsA0TjXu8scOF993hPKcfAuSH91?=
 =?us-ascii?Q?yKIipvwZtOplE1kq/UarZL6JuH0HA67ycd9cm8g894aIbBRammjyDv8CgLgu?=
 =?us-ascii?Q?n44kWMnlXdBPwW5UVOY0UEYfVr2kikFuYGT+R5qRX63dCrLGrrm9b46lBge9?=
 =?us-ascii?Q?fFvh5t2Byuw+2XOQuIVcvf6QU611J0s5mjr2mj3cBXnTcRBzxQZh49Vgfz4W?=
 =?us-ascii?Q?kWabBtaHZHZ4pdxM9+/YTgLczqo1HgYXQD166ImYPK7/skjGoy5YwyYAlL38?=
 =?us-ascii?Q?wvzov+klOdYiQWrT7bgZS54t4W0JsJfgrFPh7Pj4BRCvcpKxNYZPAibOUOE7?=
 =?us-ascii?Q?iU5NS1PgEWDgCJtjbpJ+lK3CR7nA/9tpCoRUT2n8wd9dFGaEzUllxn1LKH4A?=
 =?us-ascii?Q?N3avHhqQ19NnvW6bTNKIU2OZ37q/+hae/qhvITXAbVFdmmZ8ljMu3AeT7Jf1?=
 =?us-ascii?Q?iTTtjWUzJyEuQMwvwizwGGtB0hS9P/0dAz+cXSXXtXLahGn/xGH+oJQntvoH?=
 =?us-ascii?Q?1GHb3GCM9IHVCGScVWLtCdrh56xGa9SrME+pDCFw7A6Vq7BBInvGt1njSQSj?=
 =?us-ascii?Q?jX5Y5BxQzYm09ADXEmLR9lI22KB2diL1sDLooZyoExYzRYq4OKW13WrTaOaa?=
 =?us-ascii?Q?P8zwYLUg3Dngcf+g98I2R/d0++cBRfBPfqDm9BOfiAYyJMPptqwLZ3svoVTJ?=
 =?us-ascii?Q?JGGG2ln5BYR/2z10pO43rePo9obxva8RXDqY6Y0WvBphe6MYsTyK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c3622c6-3154-47fb-5828-08df518721b5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:48:14.0098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eW+shz6tbai6feXRsKBIJdHb4Dm+cgevgVTsgSKVWUXc6Kwwt9pU/9Md0Nyr0srfcEyG2eS2144I+hrLByRMyN0PCCm7DPlF0441Hz7yvUecuMxwDIRAvpDWUV37P5EH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11482

On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
> QSPI reuses the SPI TRE format but requires protocol-specific handling
> for GO TRE fragmentation, transfer mode selection and dummy cycles.
>
> Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
> encoding 9 when programming the channel's SCRATCH_0 register. Retain
> the DT identifier for protocol-specific driver operations and leave
> the existing SPI, UART and I2C hardware mappings unchanged.
>
> Add QSPI support to the SPI TRE generation path and extend
> gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
> dummy cycles in CONFIG0 and select the QSPI GO format for single,
> dual and quad SDR transfers, preserving the existing SPI encoding.
>
> Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
> transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
> commands so clients can wait for both DMA completions.
>
> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
> ---
>  drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
>  drivers/spi/spi-geni-qcom.c      |  1 -
>  include/linux/dma/qcom-gpi-dma.h |  6 ++++++
>  3 files changed, 32 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index f2a2f653cc0b..59d9a393120e 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -36,6 +36,7 @@
>  #define TRE_SPI_C0_CS		BIT(11)
>  #define TRE_SPI_C0_CPHA		BIT(12)
>  #define TRE_SPI_C0_CPOL		BIT(13)
> +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
>  #define TRE_SPI_C0_TX_PACK	BIT(24)
>  #define TRE_SPI_C0_RX_PACK	BIT(25)
>
> @@ -48,6 +49,10 @@
>  #define TRE_SPI_GO_CS		GENMASK(10, 8)
>  #define TRE_SPI_GO_FRAG		BIT(26)
>
> +/* QSPI GO WD0 */
> +#define TRE_QSPI_GO_FRAG	BIT(22)
> +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
> +
>  /* GO WD2 */
>  #define TRE_RX_LEN		GENMASK(23, 0)
>
> @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
>  #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
>
>  /* Scratch registers */
> +#define GPI_QSPI_PROTOCOL_ID		9
>  #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
>  #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
>  #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
> @@ -482,7 +488,7 @@ struct gchan {
>  	struct virt_dma_chan vc;
>  	u32 chid;
>  	u32 seid;
> -	u32 protocol;
> +	u32 protocol; /* DT client protocol identifier */
>  	struct gpii *gpii;
>  	enum gpi_ch_state ch_state;
>  	enum gpi_pm_state pm_state;
> @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>  	u32 id = gpii->gpii_id;
>  	u32 chid = chan->chid;
>  	u32 pair_chid = !chid;
> +	u32 protocol = chan->protocol;
>
>  	if (send_alloc_cmd) {
>  		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
> @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>  		}
>  	}
>
> +	/* Translate the DT client identifier to the hardware protocol encoding. */
> +	if (protocol == QCOM_GPI_QSPI)
> +		protocol = GPI_QSPI_PROTOCOL_ID;
> +
>  	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
>  		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
>  	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
> @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>  	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
>  		      upper_32_bits(ring->phys_addr));
>  	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
> -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
> +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
>  	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
>  	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
>  	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
> @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>  		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
>  		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
>  		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
> +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
>  		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
>  		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);

I can't understand why need put these control dwords in dma engine drivers.
Suppose it should be prepare at slave side, then pass these information
at prep_sg or other dma APIs.

A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c

These implement is also many years ago.

May use struct dma_slave_config's void *peripheral_config;

Then use new API dmaengine_prep_config_sg(), which combine config and prep.

Frank

>
> @@ -1745,7 +1757,12 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>  		tre = &desc->tre[tre_idx];
>  		tre_idx++;
>
> -		tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_SPI_GO_FRAG);
> +		if (chan->protocol == QCOM_GPI_QSPI) {
> +			tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_QSPI_GO_FRAG);
> +			tre->dword[0] |= u32_encode_bits(spi->qspi_mode, TRE_QSPI_GO_MODE);
> +		} else {
> +			tre->dword[0] = u32_encode_bits(spi->fragmentation, TRE_SPI_GO_FRAG);
> +		}
>  		tre->dword[0] |= u32_encode_bits(spi->cs, TRE_SPI_GO_CS);
>  		tre->dword[0] |= u32_encode_bits(spi->cmd, TRE_SPI_GO_CMD);
>
> @@ -1759,7 +1776,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>  			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_LINK);
>  		} else if (spi->cmd == SPI_TX) {
>  			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_CHAIN);
> -		} else { /* SPI_DUPLEX */
> +		} else { /* SPI_DUPLEX or SPI_TX_RX */
>  			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_CHAIN);
>  			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_LINK);
>  		}
> @@ -1792,7 +1809,10 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>  		tre->dword[3] = u32_encode_bits(TRE_TYPE_DMA, TRE_FLAGS_TYPE);
>  	}
>
> -	tre->dword[3] |= u32_encode_bits(direction == DMA_MEM_TO_DEV,
> +	/* QSPI TX-then-RX commands need a separate RX completion event. */
> +	tre->dword[3] |= u32_encode_bits(direction == DMA_MEM_TO_DEV ||
> +					 (chan->protocol == QCOM_GPI_QSPI &&
> +					  spi->cmd == SPI_TX_RX),
>  					 TRE_FLAGS_IEOT);
>
>  	for (i = 0; i < tre_idx; i++)
> @@ -1850,7 +1870,7 @@ gpi_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
>  		return NULL;
>
>  	/* create TREs for xfer */
> -	if (gchan->protocol == QCOM_GPI_SPI) {
> +	if (gchan->protocol == QCOM_GPI_SPI || gchan->protocol == QCOM_GPI_QSPI) {
>  		i = gpi_create_spi_tre(gchan, gpi_desc, sgl, direction);
>  	} else if (gchan->protocol == QCOM_GPI_I2C) {
>  		i = gpi_create_i2c_tre(gchan, gpi_desc, sgl, direction, flags);
> diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
> index 0a15e75051d8..631908522957 100644
> --- a/drivers/spi/spi-geni-qcom.c
> +++ b/drivers/spi/spi-geni-qcom.c
> @@ -69,7 +69,6 @@
>  /* M_CMD OP codes for SPI */
>  #define SPI_TX_ONLY		1
>  #define SPI_RX_ONLY		2
> -#define SPI_TX_RX		7
>  #define SPI_CS_ASSERT		8
>  #define SPI_CS_DEASSERT		9
>  #define SPI_SCK_ONLY		10
> diff --git a/include/linux/dma/qcom-gpi-dma.h b/include/linux/dma/qcom-gpi-dma.h
> index 332be28427e4..d2d659a075f9 100644
> --- a/include/linux/dma/qcom-gpi-dma.h
> +++ b/include/linux/dma/qcom-gpi-dma.h
> @@ -11,11 +11,13 @@
>   * @SPI_TX: SPI peripheral TX command
>   * @SPI_RX: SPI peripheral RX command
>   * @SPI_DUPLEX: SPI peripheral Duplex command
> + * @SPI_TX_RX: SPI peripheral Tx-then-Rx command (QSPI read transactions)
>   */
>  enum spi_transfer_cmd {
>  	SPI_TX = 1,
>  	SPI_RX,
>  	SPI_DUPLEX,
> +	SPI_TX_RX = 7,
>  };
>
>  /**
> @@ -33,6 +35,8 @@ enum spi_transfer_cmd {
>   * @cs: chip select toggle
>   * @set_config: set peripheral config
>   * @rx_len: receive length for buffer
> + * @dummy_cycles: number of dummy clock cycles for a QSPI transfer
> + * @qspi_mode: QSPI bus-width/SDR-DDR mode for the GO TRE
>   */
>  struct gpi_spi_config {
>  	u8 set_config;
> @@ -43,10 +47,12 @@ struct gpi_spi_config {
>  	u8 word_len;
>  	u8 fragmentation;
>  	u8 cs;
> +	u8 dummy_cycles;
>  	u32 clk_div;
>  	u32 clk_src;
>  	enum spi_transfer_cmd cmd;
>  	u32 rx_len;
> +	u16 qspi_mode;
>  };
>
>  enum i2c_op {
>
> --
> 2.34.1
>
