Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115956;
	b=TUrSl5BAX28FACRa6Q8NQ5lctpGj4iEWVsAsUxgW2sT+lDg9DNFQp7Rj0xn6kq9STSpr
	 uEt73lwUwRqg9IAIRScxUNPfqAxAdOGP8fHBpU/lKP8CfwpzSp1eHYRli9naOhNkueyKn
	 i3i1w+Bv7kWo6CddB69FAhoAanG3OQAX4B/ILlY4n3owMfa8kMh0JZ+AamBdSu+PPTc4M
	 ieksiSzGv5Htxc3+D593KA0pI6aJ4TpwEJAz6hAE6Ox3P975U2hMLBnIvQPWCs42kTa2A
	 DLeWRI+A4DCvBPz6w/LojjVV0m8OhPs6PmblMC6ng5HFeQlT6Pr2uXUTYwynfxytS3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115956;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=ZDvaknHp5sCPxA3DBLIcBfr3IadFPzaIL+KkekHVbl4=;
	b=tCxw8IYkT54RKB3HoSfvJbfYQ6FecyZ/i1AeuSWFuvFbrWieECtKTSu+Erlv80RuUGlY
	 SLMT1OJThSRGAc5oJVhgeCGivfucg3MknGWiGi9Ear6dmHq//ZrQvcOkT+FYrh9J+xG7M
	 /Qod6xe2mXWiGjBPebS8QakzALHWWRrcT5NeU1Jdtdell6cEpYD6ka5wDfY6Cx4GGkyG6
	 fnajEWXjQErPU1zszXQJX9pEsvPplrDRXOanneAIjzYeKWuk5KpZJ4IMYQiZW9ykK3+Be
	 Y2P7DyjBvqnptb+jY6XLFEQ2H45h4+ncfxD+0dzsZj+dIef9JDAe1ItPsCXGVOf6iRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kontron.de;
	spf=pass smtp.mailfrom=kontron.de;
	dkim=pass header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b="J/ZUyaH+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.98
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023098.outbound.protection.outlook.com [52.101.83.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F801606A320;
	Tue,  1 Dec 2026 09:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F801606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kontron.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kontron.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b=J/ZUyaH+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pxkNhoAoErBj2CLp0gqEdplFTH+k26dl9O6hnPhTgPDmhtDLWKCGeMje1J1BWAYzxGDf20xSZZxR6gZhf9VP6APOLDQxP5W71Ev5hEHujrndI5mwU0JqxQAUr92FUo6zUzmqx2F0SdzMgcySulGbC5d2DdB96nmWvzTxSd9Zvc2ljr/vVq7QQMI9QulvPaCTwLYA6gf4G5pK5gTinJg8HXb+VaPhrYxCcpLB29ZHpsfot6E14E9HHH/3h9NWzR0wNW8G/OU+MGBBmRQgGBCOR9+fLaEdCWxRVEMR4Czq29RP/qn34IhbF9bT3p6kpxh2IdGnt6uQni3SPQiF/FJu+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZDvaknHp5sCPxA3DBLIcBfr3IadFPzaIL+KkekHVbl4=;
 b=jlpzHxjWJiVKcMgqczsVmhQpwk/+o1wb7b36M/92KIIqJUwQxdpdAezfsmRjmbvENrQ/HiFYKGXYpbTGhLSwspv1lM0WXSWcDXf9cZw0RQdvV+uVpG9Ma3LMAyv0Npo5UbXGK5EDuozfPRWwWmmgEshiM6Hv+614tXSKjvSX27dpPX4nJQLW7IDNuayZuezNAYdma6BuGiNA91OyFp/SlDsiPPJRM3bAkipmpUtzAvbozmYpbLPmUReLxVKS9eLQC+0DYQuLKJjGcCU5HqGpU2qvAVRC9le3rnO5IukwsmbGYl0SpPOKUdTWQAmqqsYQboHL4nnxLOsvXV2JAgDTZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kontron.de; dmarc=pass action=none header.from=kontron.de;
 dkim=pass header.d=kontron.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kontron.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZDvaknHp5sCPxA3DBLIcBfr3IadFPzaIL+KkekHVbl4=;
 b=J/ZUyaH+cTDa6MrFYZ7LBFmOgIvg+S5n4cXuVksMdCDYGMBjv24hQkfCuBMa0FxTl95O4F7ivBw8kpPEsKaxA+KWi8o//jrR6nBURisb/QeQV05AM4rVq6qsOOILI0U6McbyljCnq7Ytpv7ON7gY6u62KQzzpOjbvARfW3FK2jCCEAKHl+epDQRb+Gdoe+7z0KwF8itA9JypyxNb3cDeNu6rIx4u5A+owy9eVANIizyc94thS3HwVZ5J6lauGWTIGJUUtO0tFGvnC8MqWs5j0FW9q5U7qbFven65pytunJKULe+YTe/XmDu+PbC3uxNo1tCAA/aQf4DS57isbAIcnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.de;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by DB9PR10MB7313.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:45c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:05:46 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 09:05:46 +0000
Message-ID: <a502c118-5ba4-4f27-9c23-c0ffe0cb3f0e@kontron.de>
Date: Tue, 1 Dec 2026 10:05:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/10] spi: fsl-qspi: Propagate clock errors from
 fsl_qspi_select_mem()
To: Lee Jones <lee@kernel.org>, Han Xu <han.xu@nxp.com>,
 Mark Brown <broonie@kernel.org>, Boris Brezillon <bbrezillon@kernel.org>,
 Yogesh Gaur <yogeshnarayan.gaur@nxp.com>, Suresh Gupta
 <suresh.gupta@nxp.com>, linux-spi@vger.kernel.org, imx@lists.linux.dev,
 linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261127153158.2969573-1-lee@kernel.org>
 <20261127153158.2969573-9-lee@kernel.org>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261127153158.2969573-9-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0219.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::9) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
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
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|DB9PR10MB7313:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d9b8b3c-49fa-4132-de62-08df4f8a493e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|261026140227099003|10067099003|11063799006|56012099006|261028144727099003|261009223027099003|261022105027099003|261026121527099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	yTt2xjIp0ty3iSFJtjMw30mAG5kOrxk0n6EIUFeNotsrUk/nyBQq/yWVb+OTMWXBXtG7VOf1FB93mJ0um/AUBdI6KlQQKrmPeaWUjLQWs+8pCKh/lax0Zx+JD1q1LFcse6E3nZDZjjUyMj54xGVX9mY5TQfDWxpz6PEKscxewN7xe7v8oqCz8nMPaxsvcpsiMDhYhM1ZE8j5cbV4P1WeQ6qP0astPrpectJNgpx/QOiFlZwOfopGsKIK6Hl97CvvQ1Bh4+Xau7SIM1Pd4WEpTnycJUcHYz5gLn9R6xBp8xPlZS7ZE5Ra1985SY3YQfFHQm0dXBxejgH11fpzQBcK+255Qpl1grtbwlTVp4QDBKUgCl2+D8D9wG6vuod8DAo0h1Mad6mBWBExH7NSXi+T3yhqU9YXUfuq3WN/VfbrDE69w2Ov7LOQIUW6k2q5ye4syxHpsXZI9o0GWPBe62PQ6yUUrs4YtFBIRxPKjdApoNZibdknaGNsw1TvX4Cs9ntyWell5U4xMIGeUgETuXGaz4IUuI77v4NC2/bhSv8z0pDNjxdHWRTEVT4RCM2dxKPQ1DLDBb3/8pzeTRsXY5IRaXO+mZVkdob/r284ov1AHYo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(261026140227099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eExTc3dNMG1TTVVUM0hCTEdsOVMrVVZWeldhcFQvb0ZsSWZPVTFSQXFWcXEx?=
 =?utf-8?B?eXhzRk91eW54d2xGMEc4N2N0dTVWN0h6M2ljS2V5dnFMZU8ycnA5MlpjanJ6?=
 =?utf-8?B?QTI4d2RUNWZDOWFzY1YrUjFGNjJlZnNqYyszWk43VjFqcE5zVy9GNlVFTXdM?=
 =?utf-8?B?KzVQQU55RHdoVWR5L1pVczRVem5Hb2JxWnBKTUR6ZHJyeHJQYy9tMHJFQWd3?=
 =?utf-8?B?WUVhSzlVdW1mTTloYU9zTndaRG5taExKdzFQRU8wdHluUXF1VWhiZ1hIWjEr?=
 =?utf-8?B?MEN5Sm91VmtFTmQ0MEMxT2hxc3NJbFFHUW1VNmdqZW9hWmt1dVdlRVVVeGZN?=
 =?utf-8?B?YnVZZXlzeEY0YzZJUnlZQU5FVlVDWW9GR3AzYkpTaldJdkVrTHhDdHhsVUdy?=
 =?utf-8?B?NHh1SUVtQm0vbXdKL3dsLzRCZDdBblhNZFZILzRLUVM5ajBPNGFST252bm9P?=
 =?utf-8?B?RmE2b01wYU8xbUxncXZUSVdkaXVKTVFLbGJGcmxvU2cvRXV3NUl0UHpvZzhi?=
 =?utf-8?B?N3ZwenpaM0tMcDBUb04yV1FnY0w2SWFoZnQ0djRxV1ZERUVZczNRMGRJMWRs?=
 =?utf-8?B?VmtCOEdBd0ZDZ0krUFlTSXI3VVRGV29mSk4yYWIwOEpuWFFqbUw4c0prZ0h5?=
 =?utf-8?B?enpmcmVMRGU4NmMrTXo2dXNabjFycDU0aWdMTjgrMnpidk54T21idlVNdFhn?=
 =?utf-8?B?cnhqQlhYdXZ3WDIybFZBMzhSRkpGRWNRbEMxNHZmaFJmanpvM28vRm4yVmlz?=
 =?utf-8?B?cC9pclE1V29RV2E1NytDNFRpMGtBSnNlTUcvRmJHa3dyZ3hFdUZlYkZwQU1C?=
 =?utf-8?B?Z3J0dU8wWkwzRGlkUTFwRG4wVE5sVGVuZ3dTSFk0Z2tmaHdwc09iYVc3WUph?=
 =?utf-8?B?M0dJNldHOHo5NkFlVjBPVlpsRnBoWTNYdW4vV01BdGE3YzJzb1d6SkZvSnFG?=
 =?utf-8?B?T2lqTUVibHREeEhmeXEzYWJWVGZUYzRmRFpWVUJJak9TQXZ5VVIwcUx2R3gz?=
 =?utf-8?B?U1RjeXo4ZFo2SXRabVMwZi8vSk5yVVBWNTNJcG9RM3grOURHdkE2bmFwdkhy?=
 =?utf-8?B?TmFZYmg3dUpVbkJaYmp5RjdnRjZVR0tSeFlKS0VWYW9MVkt1dlJMc0hIam92?=
 =?utf-8?B?WElnVkhXU3cvVDRDK0czY0ZyZGhwVHFJbTdBZmpkVHQ5SStYU1pIRXJIRVN0?=
 =?utf-8?B?Z2VMZ2M5cFp0Z1ZIQmg4Nis2VkF3LzFXNUFiaHdTQVRHODI2MnNjV1VGYktx?=
 =?utf-8?B?cjZYUnV5SnJmd3hBZkJaTjE5elVxSkpLWC9NUE1uTWdIaTRDK25kTFczRmh5?=
 =?utf-8?B?a1NmZnpUYjB6bG5IWndMbFZsR3QxVWpkMDlNWFFYZmh5c2xydi9iN3A3Rm5F?=
 =?utf-8?B?Z1FhelF1SE5uTDlibXRjai9yNFhVQjhhcmwxSzJaVU84eERvTHdrZ3daZFVY?=
 =?utf-8?B?ZXZLenFmRVFseXh1SWF5dGFZZm5taE92UGhWSVViNDg4dUprTm9DN3I2bEo1?=
 =?utf-8?B?aU1rUU1oQVIvMTJES0t3UWVjRUM3MEV1ei82V1pRb1FGU1pkd1FrRmtUNHUw?=
 =?utf-8?B?WDQrbUx0NmJSbUJqTWdvcm16ZENkSnJBSnpEMlFnYnZUd3ZBK05OcVkyMWl3?=
 =?utf-8?B?S2pObWdpcm9PTjJ5V0I0WkowaExQRnJ2T0ZCVk5TNy9NaVFpc1hkUE9tQXZ6?=
 =?utf-8?B?ZmxjQzUwektmZkJlQmRXVVl0YTJzcTh0L0RtemVxdkdwaXRMM01XSVQ1dXEy?=
 =?utf-8?B?UW40T2VVQUNuZHZRTFVhWjJyd1pFa0pGM1I1dFBFSGIxR2F6cVpOVWl0emth?=
 =?utf-8?B?a0tGYitvcndIMm10eXZ1azl6aXpuUXhvZWJiWDRvdkFYM1FDWC9BTnRiWk56?=
 =?utf-8?B?VTJjNDY2M0p3Q3IrZTMyL1RTTE1BTFgzMDJQSXBRVThpaTM3YjJUeUJaQWtS?=
 =?utf-8?B?WGRkbGxMdWpEZGRxYndZTGU3Z3BPWXRRUVdBVEtURGtVSzVzRWdLZnU1b3V1?=
 =?utf-8?B?R0R5KzhyZUxMZTNpUnZ2R0d5KzNXd1NNSzc5a2pGUXl5Z1VIdXJ6SzMzZHNx?=
 =?utf-8?B?cFdTUGhicUtMMmVIcFVvcDh0dkRMM3JRWlZWRWxoQW8xSnRBSjNkejQ2WHk0?=
 =?utf-8?B?RXU3QkZudHJsVFkzcG5GWEFXci9ROEtyNEREdnFza1Fsemt5SUFyQkNkMkdW?=
 =?utf-8?B?S3JkNXJUcU1yR3hIZ1ZTT3ZaU0gxb2dYVnFhc2NncDZsTy8vYUVFWXhpK2l6?=
 =?utf-8?B?Y29KcDY3THVVNDJJZ0RJblYxTjliM2FBZXRnTUN0Sm8wMEM5OFdmdldSVWpy?=
 =?utf-8?B?YWxDMlpQUmxWSkxCS21DQnZnQlVSQXNPQnFFbVpVRWFWT1BGRlZIckNyd1hW?=
 =?utf-8?Q?74N/nHlxlsHkSj8E=3D?=
X-OriginatorOrg: kontron.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d9b8b3c-49fa-4132-de62-08df4f8a493e
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:05:46.4636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UWPYJFcWq1/8ZD6YphIGwCPfaFCdEGyEdnFbTtAQe/FNxKOnVLE3nWoZe2wvaRDaiJc6sUzYpu4WHmmhQcI2/TpPUMwViBHAmSoYR912VQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7313

On 27.11.26 16:31, Lee Jones wrote:
> fsl_qspi_select_mem() returns void and silently gives up if either
> clk_set_rate() or fsl_qspi_clk_prep_enable() fails.  fsl_qspi_exec_op()
> then carries on with the operation regardless.
> 
> When switching between devices, a failed rate change leaves q->selected
> pointing at the previously selected chip, so the operation is issued
> through the previous device's SFAR and AHB window.  If the failure
> happens on the first operation, q->selected is still -1 from probe, so
> those offsets are derived from a negative chip select.  On controllers
> which need the clocks disabled while the rate is changed, a
> clk_set_rate() failure also leaves the clocks off while registers
> continue to be accessed.
> 
> Re-enable the clocks even when setting the rate failed, return any error
> to the caller, and have fsl_qspi_exec_op() abort the operation when
> selecting the device fails.
> 
> Fixes: 84d043185dbe ("spi: Add a driver for the Freescale/NXP QuadSPI controller")
> Closes: https://sashiko.dev/#/bug/linux-719261ef-312e-4a94-9a84-fd42a411bee0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
