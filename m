Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261558;
	b=ZFZRQEdoNMz+tlQouSL8XQ/sIuBLd6ZZbPEPdnvFbeCkO9otZ5y1XHxjA5j+cPmRpdrK
	 fQmHMR6mzH5ANz5O2Y9ods2mQGOdqJuxdzD/eYmvvoSOrZ5bNAa53fKdJl9abak/yf4qO
	 LLUvjLN0xxgR23y5pVVQ80bYHD/quWESzZKfBDJX9kccb9mTgCE99w+9KJD4wpYICCyHD
	 cMh/mM4ww5s8qgPAtYEsqB2K35H3o8W4QMn3Wzhb2HqpI/MvU4XuZNN585Vchm+3ZK0R1
	 SkjJ3Mpup5oMAlTfjaChhfPGEaPG94hgwMBrt7g94sH4yBDRRrPGzBTIo5zysG6xE9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261558;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nGMb/0PP/EH43M+vvnQEhv/vmYE/heeJsQ2s0y4H01I=;
	b=kDhwvvo6q/d4FdX3yRuI1LsCPExNA0OPiWGAQgHrFvimUP3TbFyD1fIPOM1BkMZQXPEE
	 6EICHkfzubRlExMBaccOH88TgTocxC9ZdgJuZ893ZLH8A5vnSstIiGyzEfC6v9bZOgmkX
	 n6M1qbJrROR6vR6c53hvR5gbgHhtBqzNLxoKN3MGSUuLGXDflffbnMUg8KbMzrAo7A5uB
	 OeIOELzE3kd+QVGGTRE1seZRMaL8cO0ZxPZax9IKR6OUv96JEX7VOMxzbJrrImesE0kq1
	 bUXxwAfQaCAroKsv8oBYvZnTe+ckpJ3Sj5nan/bv9sJotUqpfcIAoSXtHqOH2KwATDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AjIhwf57;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011052.outbound.protection.outlook.com [52.101.65.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40F1606A329;
	Mon, 14 Dec 2026 15:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AjIhwf57
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F3s6HGa+DNIV6OweO9ooIAANVFFY5MQW/x59wlKADgn40gbt07jbgCgroCyy16zQFkPJMhvSzKb7InhKPYRYQzMXEjRZ1Sq51piOp/ABXUJchgVOtJqcx96scrEDYvGz3xMHDOwinoRDHqderrKpFR0eRoBCdL/Cq1YrzT0aCROmb0qD20gw07Y+K+vE8gfhwinQOx597IDgZ0nob2VL5o0CiIkPxN8Tr7Q/R1nay4TKbZyU1CU8HjODc+CgB6GoZzhggb9L5sCQwK0z1q+NcJ/U/YtoTLiBEpzLkCMHlBKaa3ZVn1bSQnyDoxYFSoHZdjMEbot3y4r5PUfkR1FQZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nGMb/0PP/EH43M+vvnQEhv/vmYE/heeJsQ2s0y4H01I=;
 b=onWum2euUaploFBnwgiYwiYBZKpfqvmZly69O3k3AuiVNgoDBvWQ7JEMbR5HWNuQZkalFiOGbrxqGGPXdaYqjXaedLey7rZm5VyIL+NBYY3ywlS1LOeztbj1oizwy+dJjFAtZgff2U+/Q4daaLt5oy86Y2Cl0F2YxhMRE49l06ONmVziL/c1fjwU6LFVQBmp9i0ECJ3ZWnrn9HgXik/jwCQLY0t0SRD7Jw7fDOuBdFRZY/RZ1HgAWvLM9P67OK9/X/C+L3vaf4Ui4GpGRfPnMI54nBScB5yytBJ7oZhzcWLiPhkA7SZ5EkmXfGSKEiPh2Y7wJzX+ajXz9O5WQOIdaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nGMb/0PP/EH43M+vvnQEhv/vmYE/heeJsQ2s0y4H01I=;
 b=AjIhwf57UOc4nLAlRjiULPvpRnGcnXeyA5BAM4mOxJF49ui8J/uHiAwsCHVBuAYjH9PUJfAaE659Enf/DUupKLiPaFt3OxMxvqX1IPNh0fbfevMh+qb0mdx3memSqATDzAdUd1UVTKE0nZyEYcQUaAbkj6cEnBNQ45gvbXEX2aYWnHHfH48pVXimIN+qP4naknNvXFCzDrqXTE4WkpjZFVCR+TVeE1XM1zHL/JRb2+4EOpUQ2P5e1WxQkWqB5NPcYHlRNiyVxHs53qdv2VvhMrky5FSV9UKRGg5nm7BulDTd28w5pYIcaCZATWvdsipqAO94HCiGzeM8D/sGHa2WIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB11662.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:19:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:19:07 +0000
Date: Mon, 14 Dec 2026 09:18:58 -0600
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
Message-ID: <ayAI4tXPP59fyYqi@SMW015318>
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
 <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
X-ClientProxiedBy: PH8P220CA0032.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB11662:EE_
X-MS-PublicTrafficType: Email
client-request-id: d865da9c-d25d-486d-895b-62bb130bd97f
request-id: ade0a129-09ae-4f0b-2ed8-08df59f598d0
X-MS-Office365-Filtering-Correlation-Id: ade0a129-09ae-4f0b-2ed8-08df59f598d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|56012099006|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261022115727099003|261026130827099003|261022075727099003|261021130227099003|261009223027099003|261022113327099003|261021123027099003|261021135927099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lfvVVcyleFGSD83ZicQJMUOLWVUmfNYmhIjlFwaA3gmqC9+vmuEdnMUG9P16hWCVyr5+gI4h0zwWOOMLGP1rJLCQpE0Vu4FzBclvaTq7VyWA6lkgcP7J9Kz1KVQsFoB+fCS8YtMopiNnRg6ND6gOVde49iNlEXhUIuuySobLg+zobWJh6nCwwKvdCJuD8KblVMYKcvQmX6xGjKWSp2ehAroBZ5faH9YRrA3g4TXSMkjt7mLUwWydLByr14M6aDb2QChdas3+1ERicut1mrmktlkr7FMgCYdugte2ypF/3u7jHGHrCRyXoiRnHHWryKCALe0ZjGjRNP51qUaGunIp3c8shdTZrmVUQeq9Jky5ym1JR7N5nACpo5vvvlpGSrALipc0RqJUrHwcLNGLcd3quzNVcrLbQwe4A9MWnCQbI7PxvCoD+FIHxOybJ1WO64OPrCTwhk22nxT583rhxDHFrPJQM0I2tzV8DpG/43lrdnekf6gzq8QKW+e7SRnSG55OQpUh+kp4O1umLmi9feyJ+TfDvlP/en7I89JRHXwtCBjMQhV8E4EPVf6uj97OwTgJRTfoOkbCFKp+pVCHECiHlW+njp5RrmRvHoWxOX3K328HKZ7XQBqSXREO7lvcWXMUfg1y5dXRtz5FkqaPXCNF7GWStm0xejEQfG1H8X/KxLc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026130827099003)(261022075727099003)(261021130227099003)(261009223027099003)(261022113327099003)(261021123027099003)(261021135927099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xccW4lhYMJcBIUljyz/Pgh9hjr/JytcKti27k2OOOh5d6fMy3Jlx3aKDSn+g?=
 =?us-ascii?Q?xNRzUY1u3Y4QGnvRt42ldFzg3GPCGzxnvVVDhub/k4NcN/bndy7fot7cT8eM?=
 =?us-ascii?Q?ZnuhxoroqiUTFbTDuNtTlMtrGT6mxClxK1Wlmfa/m7EXP1FgrSyIFy3pud/o?=
 =?us-ascii?Q?K2G7KH5Q8/p4fcfz7Hk+XcAyrGKL0mDfTkvBMoGO9mP26kcO68RIqG9rA2A0?=
 =?us-ascii?Q?9cyWqAIYW8FimbcGmVW1EKWZ70RN92Nu9gAQIhAXmOlG9wVFxTikKKK31/y2?=
 =?us-ascii?Q?tikBPgeowImKvMPPNWnzNgW63tDi2i6FSEcLnsSOV2ZZHq7QCEcn+W5PefHb?=
 =?us-ascii?Q?uSg9c5sgxDFO5aUo5sMLQ1qhTecLf18Crhe/utMyE+pM8KUu1glmD61atCb0?=
 =?us-ascii?Q?89yRMQcnUPtqIu6pzXXd0e5yYtDfp+T/x1wA1cL7plqzxECcMo4vdchJwfnp?=
 =?us-ascii?Q?H82R/WwYx9cn6g5hD1uH0MEARAUd47QZd7M9XZVLrxDqrwAFeP2qQFpSLL6B?=
 =?us-ascii?Q?Z874XOuuZQ3KDL3ImkPTTSDofaJMr/MNGCWcL1pLXFgrveUj6l1G480cK4Pg?=
 =?us-ascii?Q?i24xE/Mtol0sVw0eWY7CkHJf6Au7q541kpDma6Vo9Uod3vRhp/X8SqYxfP9g?=
 =?us-ascii?Q?emu2gr++HYKpccpUXTobqj+VuIu9pPb/xlvDE94q1URdpxvHicGpzIyXcRWf?=
 =?us-ascii?Q?pzpjUCx18otCaLDRgIAPcesUjaW7Qh8sR1S4yvX+uh7Eug7uBBAjvOGf4V0V?=
 =?us-ascii?Q?smg4q5Eto6YTYklKKXwkO6lhLaER5qXpim0opArljSFmzfbE+uTPuXVjKDC4?=
 =?us-ascii?Q?+E6BtYvqKFwngxxPwfBXdLuw0jeN3QTOal3ptIq6bEFfjhMClb/wbtthTeTO?=
 =?us-ascii?Q?RNCgxRP3PvaBcWAN724I6f6XF2Ha+zWRum2esuIAiTAeWMMaWA+hgRHrZSZ/?=
 =?us-ascii?Q?3WUe+nknWYTEKazNmIX/xC+rv5QIKJRtL1nF65J3WiOzldfvxoFX+MJWMtR1?=
 =?us-ascii?Q?aX6aDwDM1NPmSD/Yd0rr8S/2t2rjKVKaJ4JYR+WneXVYFcKqne1i4aUWD67k?=
 =?us-ascii?Q?3YaJrdQ2Xw5Qp1NgWMDwXcTHMo9KwLJdDHgDy45GS58RkUXFxni+TbnXxcLU?=
 =?us-ascii?Q?OeCxr1+PAWDTCebHGFJ/V1MG4XVYJyZVfki5WujwYktxw/7kzHsY5NBEkcf5?=
 =?us-ascii?Q?dp4ADUrslAUuXcZe+cLvTYas+bMKcE1W7h0IJCgiTajBsspOBnMPxt+gemf6?=
 =?us-ascii?Q?Ym5l/8mBuNrwSQTl6UVpxSquFDSgi7uzdUVUV2D8xmHRAxkR49Xr9I+Qacp9?=
 =?us-ascii?Q?JajEpDI9uRNivK1Et7zqbNYEZDUfB3os+XPGMrP0DXLVgjNVpMgpdH4OVZsf?=
 =?us-ascii?Q?y6kGaa5XnTxDn9+QgpaeQ3d5Qwqf7SGCdhWSfclB8SfZYV6xPT9CcC6fttsC?=
 =?us-ascii?Q?3P1BTJd1P4szzLTJvXIab+jbFVmTYCxcb/ZmNgVih3IIr+pyK4C10zqSxhg8?=
 =?us-ascii?Q?AMUyMFnpfVQxCb/+5a1+/7EptkOXf67GS2nXGqCwNEBoV4u+hnefZzgbKsHr?=
 =?us-ascii?Q?QHwacyAeUnjyWSIwWtWU/am0yC0XNU3n2zJAGPGXWQIhzZvLDJCEtVadnf9y?=
 =?us-ascii?Q?iEBfo118137nvqxUiZa1PVVYzGj8IEL60WND2gcKsvYnOhEy/UYlPsgMYpIk?=
 =?us-ascii?Q?A9dbdEzYmtXJD8SwiPy7JMZSDCz3EUynBwwgijsyTOR0KnG4cQAgGtBbF/fu?=
 =?us-ascii?Q?7TSKVPXKwOJ2ygn3qJGGPDDnEKsGBVNvsdErOo3RZ9BexpJRMnd6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ade0a129-09ae-4f0b-2ed8-08df59f598d0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:19:07.8102
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ndm0HKWqTrlh5HrLAWLgi2oo6pNPD6wzavYqt3BlUy5xQPjQ+bIozfPJpfB0+pmB6JMRyPdO4GqiE01WAU/BS4lgcTqDfGAu4LDIFUi4v3sBlRr9mavR9nOC8S0lxlUT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11662

On Mon, Dec 14, 2026 at 08:39:34PM +0530, Jyothi Kumar Seerapu wrote:
>
>
> On 12/4/2026 3:18 AM, Frank Li wrote:
> > On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
> > > QSPI reuses the SPI TRE format but requires protocol-specific handling
> > > for GO TRE fragmentation, transfer mode selection and dummy cycles.
> > >
> > > Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
> > > encoding 9 when programming the channel's SCRATCH_0 register. Retain
> > > the DT identifier for protocol-specific driver operations and leave
> > > the existing SPI, UART and I2C hardware mappings unchanged.
> > >
> > > Add QSPI support to the SPI TRE generation path and extend
> > > gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
> > > dummy cycles in CONFIG0 and select the QSPI GO format for single,
> > > dual and quad SDR transfers, preserving the existing SPI encoding.
> > >
> > > Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
> > > transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
> > > commands so clients can wait for both DMA completions.
> > >
> > > Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
> > > ---
> > >   drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
> > >   drivers/spi/spi-geni-qcom.c      |  1 -
> > >   include/linux/dma/qcom-gpi-dma.h |  6 ++++++
> > >   3 files changed, 32 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> > > index f2a2f653cc0b..59d9a393120e 100644
> > > --- a/drivers/dma/qcom/gpi.c
> > > +++ b/drivers/dma/qcom/gpi.c
> > > @@ -36,6 +36,7 @@
> > >   #define TRE_SPI_C0_CS		BIT(11)
> > >   #define TRE_SPI_C0_CPHA		BIT(12)
> > >   #define TRE_SPI_C0_CPOL		BIT(13)
> > > +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
> > >   #define TRE_SPI_C0_TX_PACK	BIT(24)
> > >   #define TRE_SPI_C0_RX_PACK	BIT(25)
> > >
> > > @@ -48,6 +49,10 @@
> > >   #define TRE_SPI_GO_CS		GENMASK(10, 8)
> > >   #define TRE_SPI_GO_FRAG		BIT(26)
> > >
> > > +/* QSPI GO WD0 */
> > > +#define TRE_QSPI_GO_FRAG	BIT(22)
> > > +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
> > > +
> > >   /* GO WD2 */
> > >   #define TRE_RX_LEN		GENMASK(23, 0)
> > >
> > > @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
> > >   #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
> > >
> > >   /* Scratch registers */
> > > +#define GPI_QSPI_PROTOCOL_ID		9
> > >   #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
> > >   #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
> > >   #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
> > > @@ -482,7 +488,7 @@ struct gchan {
> > >   	struct virt_dma_chan vc;
> > >   	u32 chid;
> > >   	u32 seid;
> > > -	u32 protocol;
> > > +	u32 protocol; /* DT client protocol identifier */
> > >   	struct gpii *gpii;
> > >   	enum gpi_ch_state ch_state;
> > >   	enum gpi_pm_state pm_state;
> > > @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > >   	u32 id = gpii->gpii_id;
> > >   	u32 chid = chan->chid;
> > >   	u32 pair_chid = !chid;
> > > +	u32 protocol = chan->protocol;
> > >
> > >   	if (send_alloc_cmd) {
> > >   		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
> > > @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > >   		}
> > >   	}
> > >
> > > +	/* Translate the DT client identifier to the hardware protocol encoding. */
> > > +	if (protocol == QCOM_GPI_QSPI)
> > > +		protocol = GPI_QSPI_PROTOCOL_ID;
> > > +
> > >   	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
> > >   		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
> > >   	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
> > > @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > >   	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
> > >   		      upper_32_bits(ring->phys_addr));
> > >   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
> > > -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
> > > +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
> > >   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
> > >   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
> > >   	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
> > > @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
> > >   		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
> > >   		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
> > >   		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
> > > +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
> > >   		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
> > >   		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
> >
> > I can't understand why need put these control dwords in dma engine drivers.
> > Suppose it should be prepare at slave side, then pass these information
> > at prep_sg or other dma APIs.
> >
> > A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> >
> > These implement is also many years ago.
> >
> > May use struct dma_slave_config's void *peripheral_config;
> >
> > Then use new API dmaengine_prep_config_sg(), which combine config and prep.
> >
> > Frank
> Hi Frank,
>
> The GENI SPI driver already supplies the peripheral settings through
> dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle
> setting to that existing interface.
> GPI hardware consumes these settings through CONFIG0 TREs, so their
> hardware-specific encoding remains in the GPI driver.
> Converting to dmaengine_prep_config_sg() would also affect the existing SPI
> path, rather than only QSPI.

It becomes more hard to switch after add more options. Convert is not
difficult as what you image. Try it.

Frank
