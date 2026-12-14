Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263358;
	b=v6Pi8jNbvAyzOeWgLzUWUKURErzW9M8asFO0NlKtW9PiojDlFN0xLFr5Uc3RGUe1gEqk
	 diMIpfj0MddJTdrWs/o07Fo3jsj76AGiAzhzlvoWKg/gvz+vHrRo+52+TgOcUHCY5cMBj
	 KngWgdFmpoPboLWBJGYoCOj4qTHpvCI+dMTLXtXjDVHnbVuRBT+yKEiPDXKqqsvdUtuJr
	 fvV/ihndu6L2FtPZHkYY9ZJ9bdeDgOKMt6hei+gqpBuh2qCdkgVWkq87ae51OC768BkvT
	 A0005jwIppUwzq/NZQ7MdP+B09GKn19IeTvum2s2WqkrRTYJnsB4uzn2ySbG32s2GpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263358;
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
	bh=iQUDGvsnPy8CXasy3HZWMdj0YVS1RDMNIyRkWxVVR6s=;
	b=Xuuou2u1YNdwjcpvyjQ3xyvYVcddtNYqQTjmwNK5ydFnNkTYwbMkNh+YJ43SRnx24WIi
	 eEMQB3m6yhdp81XIK6Qd80hZrNezaDMJibwVnMzFBNv1MMjoWIfP7BPBV6VBA5JoKUkXv
	 iiH9bq+UQfMQb4LXP+Oye1QgvNj2lW+1SLDdrmw9QBdZZyAz9RFXCOmgXBuD2Ea3Bge/+
	 7hpgjPv4kIOKavsjKJxkLAFcbYd3rAcyZfyZBorIxiTn5SvhniyPsU66FmJfqg5JHJmUr
	 oyI1RAP1hOz/CnHQJyhisE7FJXDz88O8On3U2glhq9jUN9CRTWjgUwtdGTkf5dGQRUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JuzcWjOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013048.outbound.protection.outlook.com [40.107.159.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F82D606A327;
	Mon, 14 Dec 2026 15:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F82D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JuzcWjOq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c0Ixzgjkbi+9BLTRQ+rZUs5R6Y8cIPiBTpwQMtgeBzMvxLKnF9N2LXFzI2browPly6ZlMCyry/q2c+ezH/yGLmI1w3g7uHDWvHnugb3vNa71/vwwsofPcJRXHLIKCXFaOCEHp/+X0Nf/fM2VgrwHb9sI7fBFVL6Y97J23R/IFQhpX6inT+7yvxT3HkI6bl9NUE3oY72dB9qbn4i58xScCNchWDeVdKNoiDUvPq/qa9hj1zymHYSu/R56ooDqxzFl0F60mOHUKPFqp5m53RNK0T7PtnZ1tPhQVHLcPFJtK1KK3eJKZZWV8ZhlnCMLvojIgpzaqOzcAJ0SOxA13Swfkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iQUDGvsnPy8CXasy3HZWMdj0YVS1RDMNIyRkWxVVR6s=;
 b=QjEvG/1Bk4TiQi8j+pmYb/kdtOZDOI/8vblei5ShWt5Ya89959v19VaTunuBSL4ISwDY4PjrtMCcdhCqALj3Uti9zJSsf8/IpuOO0oczf5ZumPnzjx9sDREq3GsMffZsoaZ7cLEcwCAP7LfpCrQIVU7DEzzxEMjr24mOwPDe+DRMxv5CgLrxDzj2OVv4k/6z852c8d3LBQW7h7ttsfYBhshHB4IfJxd238qwLQFuDlqU1maDz4RKytDVOAR0MlFAIjTUAslTuy9zatKCX4PAhHIImpHGiJeWRKqyxy7MK05q/5fHnYu1y9K273iJGNvS1OUSPAgggPYFxdJlddwesA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iQUDGvsnPy8CXasy3HZWMdj0YVS1RDMNIyRkWxVVR6s=;
 b=JuzcWjOquvk3MIzsh+s3hBbWg4/Xx0BwiVVNoFx3sh64YpWtG3g57qMZYOQOwdK5+/JXMOPZWnmGKg/U8HKJi5z50MWP2zLGwXx5JctN+Qz1OwnH1dDI4fU3mOvaVmr0oQqofF5u4EG3kb6P8wr7D3uJY34S+YyEl8pgxhmwtISlmw/uai451x0AKcI4pHPZYoTIRj/qviGj0JFV+JgFxhKvmQuzNI8aWq6IN66JPCN+f0PxlgO5LeLuZ83AIj06lYL/V/gXLLq/IobJNUyW7YjKxJIWNsJ0jSXjVlOT/q0SC3yZMEfWqZki9prpOzzRnIy9DGeMkhQcuPw97MrmgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR2PR04MB250856.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:49:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:49:14 +0000
Date: Mon, 14 Dec 2026 09:49:04 -0600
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
Message-ID: <ayAP8I4EMyM6MmoA@SMW015318>
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
 <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
 <ayAI4tXPP59fyYqi@SMW015318>
 <9e426d3a-1601-4215-a922-99f33ec5e03e@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e426d3a-1601-4215-a922-99f33ec5e03e@oss.qualcomm.com>
X-ClientProxiedBy: PH7P221CA0032.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::35) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR2PR04MB250856:EE_
X-MS-PublicTrafficType: Email
client-request-id: c61ae11a-05f5-49ef-9dea-c2d45a37e620
request-id: 3d5d5018-d6e7-4a7c-131b-08df59f9cd77
X-MS-Office365-Filtering-Correlation-Id: 3d5d5018-d6e7-4a7c-131b-08df59f9cd77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261022115727099003|261021123027099003|261021130227099003|261021135927099003|261026121527099003|261021121427099003|261026130827099003|261022113327099003|261022105027099003|261102123227099003|261026140227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	jIcLtbEkJj+jn6z5hLjK83Y3eE6bNHEXbu6LQ+it18sCMjBAqnUXkYb2pgJkFgxD+04bNd5hjA0nqU/4zckQeoR1OS8zFKiJoe8FP15Jbpcz2wkSAJuIwisJf/ygpe4t+Knu1zwHU0E5IZ8lZdKh2ltfuuFdJXTZX/vMokYrTp3CVW6z9pc+SpYNap8eE1sQtitd27j8zKOSuPQTfhB1D6DLJYG6CT3hZIGK3me6za2yOb0orE77YSHMa6Xk6W3rra5XAdg5xymbf8TfNVAF+6J1YaWNQ0HKL0SkUjSGoXLXE9o6cuDtGvIPq2tboBPPGPE95txCiQscMMJlP753pegcjdm8L6vbA021z3mGJtupk12wndDCcsBjGJqI11eqra4TsE+CPWemVazYzyR9NXxhjNoQJflswQZkbU1zxi6Y2Zam3visvQ8tnNANP+5f31jOMp/PtSDu9nNzP/HCXL6I6q26BBddXWKaUZttUxv+bwoHo+AkuZDx4mVvWwQSNa6goKGKG1D9sDYpeXpwMpHOifxNcuYmZPZTchoAm/hRj8ZigayicPGAfHtmTyeqv7OE8AHiiWk93ed36SZ36TLe4JvvZ0qvV9sAuO8BO2/Ed6hHsEDPB6r7AQanFpXPyqUgoQ9zfsbchJAWPTyniiPRjsaQPKpJFRt5vz9qH4s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021130227099003)(261021135927099003)(261026121527099003)(261021121427099003)(261026130827099003)(261022113327099003)(261022105027099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fzVlZh2/gJ4qtFzuMzGz/wdqOOgX4GtyHzK+qhGSRYclq+YvvI8mxZe6wlpY?=
 =?us-ascii?Q?VYTkR8l08ljUolt68TKKJbCyuDI04R/oIEok39SLweep/FxAJybKIcVyVcni?=
 =?us-ascii?Q?BNrdMC4/ih+huDLN+ct57bqr1GkY6iT0xGsbOzgaOIo0uTDZ4v8hcMGi84Ke?=
 =?us-ascii?Q?sxDeP7wMwuupsW8YiRB1ezOo8sIm5s14RLq5W1H2ZrBe4T+nVA3kJY6qTQri?=
 =?us-ascii?Q?dh/sNQqEkOS7HDgKgSvtr3pJnTr4c2Ebr0fL1muZv4clZND3wQJKpwFywUnL?=
 =?us-ascii?Q?ZQK46dZxbYaMzoz0/u/GXW8BtUMFuw7uFSpGIiJ1HIB9w4orbhmy420lgJ+O?=
 =?us-ascii?Q?XGmHqmPCBIKNY+LrCRPsOk5nRWOlPnHBesWr+wjG3w5I1HShzAIR7MbL7KZJ?=
 =?us-ascii?Q?XaYTOUlsar5BS9vMfHEyv8C7Wa5d8eGGo/efBZ6NUYelvy0uxnkdKUF49Vch?=
 =?us-ascii?Q?BYhoAQysCkYfwgToL0cmXtvoceZ3U9WGRgvZM0y0whU3z4mDJZwob52TK0FR?=
 =?us-ascii?Q?73EDte1og1Jy69IHM90BbqyW3e7BkpZ8BFBPVe89jcWkn0TnBfLKfXO2DDrq?=
 =?us-ascii?Q?d+yffS35s5IrM2U6jtFyi7ouIRrznX2gvSyzHIRLR3DSQPu0Z4c8ISAiGX9Z?=
 =?us-ascii?Q?BRkBe1wefXFgbVjtm1j8xMyPzsjhZ0EblDDhzU7hE3eqaNLn7/2d9A1ehNP5?=
 =?us-ascii?Q?R3s59cVczipZ5OctyQrFtAk2Bra8AIxVrAsnxiJn6VnH6pBjszW8+FYimXxn?=
 =?us-ascii?Q?avx35Nn+ySzwYtUuhicer93bZAQYphhs60Ix3u7KAmRqbcdO9oda3SH+efLH?=
 =?us-ascii?Q?9zzPL6FrfDm5/e+F+x+MIPoKf+uA2ijDl62HXtoUnitsTr/RKANdClIE0odT?=
 =?us-ascii?Q?yIlFxiSnpncE6M4S7UbCSG/bfWYfClqr1XGDuSt2y1MYqL3TxbPu37YUOKf3?=
 =?us-ascii?Q?xOWKex5NKKevxbLmuLh3pfKzba4LHRh925Fr7utrP4Gabc2x89ltUlYFHM+C?=
 =?us-ascii?Q?IUNY+s3D3UlTwKoKGiIIWZSDIlBbHepSBJ11IcHQiK0009bT0zIDB83M8dtd?=
 =?us-ascii?Q?Z0Oc8a/ZdkmuNZdY64AUvf/lgcusAlR//r5HV0JgO9aH/yscAcvoxMLiwRej?=
 =?us-ascii?Q?l6PhPZD2OqQzi58a4YMj4Go1BOhCnVU8DEw7/Ih+khgN4W5eP0VY59Ds9Z85?=
 =?us-ascii?Q?jReRiF2dtPhAwKsHNYyZize7CQzPnN9AkZg9R0xj7exR6SvP230TBoY9nvY8?=
 =?us-ascii?Q?RCnGbMZQ35WFNcKyF2O9MWuQy8eBt1cGS+tv6rAURCgmCGvDrEhZof5X2kPO?=
 =?us-ascii?Q?tYICTj9hajFnMxWyFgC1egqxUbRfA0mT2bNvgD3rRD/dvqoUAGh9kPZzr+Rd?=
 =?us-ascii?Q?hGfeu9RxtVmTmP+uCUx107qU1u3QjO0v9ahewTnLXSI6WVC+GnbYRfYc9GkY?=
 =?us-ascii?Q?BvY7z67RLRbGHDW9s5OkCPMakkY7G1AcLlt/ePlv3ZlNadxvbmycYgD0+VhW?=
 =?us-ascii?Q?yWW+fdrZBNwIf9ZiiWDdAkr3eWHtWbJzRGIYDcNXljNQfUBw4zWlIlE4AQju?=
 =?us-ascii?Q?/qVFRcMEt2Te7XUaw+eUl93HPZdA8qIbOQJj2RlJWTlckwbQ3vRNXlTkrvUh?=
 =?us-ascii?Q?5fy3EUzdcxQtjY1uIoNxaKgcvmBqKSGB+BqDofsIKbU2dUVEzREYUW8YzK6v?=
 =?us-ascii?Q?Vr28St2F5aPHV8nLzFngH0LlcFe/C3DOKdB5IM2kwNYe1uWnlbKNBIj0QAkN?=
 =?us-ascii?Q?+NAZYtcBVgCwEr4qe6nYWXUVjg3/uDPkQcBxL1aWggvdXM7Qfm6R?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d5d5018-d6e7-4a7c-131b-08df59f9cd77
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:49:14.0967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WIP0pkPi8le8+7g2tZZuZSBEbrlHN3TIE6Y1ID7MAR/nn5DDYI1IH5dzsDfc2aGQqusd+RNJjDiU07TzXMP/IoQwFGhWN00BS5xxiRoh0fT0ktI64mXv+L1PQAjkdnxe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB250856

On Mon, Dec 14, 2026 at 09:11:47PM +0530, Jyothi Kumar Seerapu wrote:
>
>
> On 12/14/2026 8:48 PM, Frank Li wrote:
> > On Mon, Dec 14, 2026 at 08:39:34PM +0530, Jyothi Kumar Seerapu wrote:
> > >
> > >
> > > On 12/4/2026 3:18 AM, Frank Li wrote:
> > > > On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
> > > > > QSPI reuses the SPI TRE format but requires protocol-specific handling
> > > > > for GO TRE fragmentation, transfer mode selection and dummy cycles.
> > > > >
> > > > > Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
> > > > > encoding 9 when programming the channel's SCRATCH_0 register. Retain
> > > > > the DT identifier for protocol-specific driver operations and leave
> > > > > the existing SPI, UART and I2C hardware mappings unchanged.
> > > > >
> > > > > Add QSPI support to the SPI TRE generation path and extend
> > > > > gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
> > > > > dummy cycles in CONFIG0 and select the QSPI GO format for single,
> > > > > dual and quad SDR transfers, preserving the existing SPI encoding.
> > > > >
> > > > > Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
> > > > > transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
> > > > > commands so clients can wait for both DMA completions.
> > > > >
> > > > > Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
> > > > > ---
> > > > >    drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
> > > > >    drivers/spi/spi-geni-qcom.c      |  1 -
> > > > >    include/linux/dma/qcom-gpi-dma.h |  6 ++++++
> > > > >    3 files changed, 32 insertions(+), 7 deletions(-)
> > > > >
> > > > > diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> > > > > index f2a2f653cc0b..59d9a393120e 100644
> > > > > --- a/drivers/dma/qcom/gpi.c
> > > > > +++ b/drivers/dma/qcom/gpi.c
> > > > > @@ -36,6 +36,7 @@
> > > > >    #define TRE_SPI_C0_CS		BIT(11)
> > > > >    #define TRE_SPI_C0_CPHA		BIT(12)
> > > > >    #define TRE_SPI_C0_CPOL		BIT(13)
> > > > > +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
> > > > >    #define TRE_SPI_C0_TX_PACK	BIT(24)
> > > > >    #define TRE_SPI_C0_RX_PACK	BIT(25)
> > > > >
> > > > > @@ -48,6 +49,10 @@
> > > > >    #define TRE_SPI_GO_CS		GENMASK(10, 8)
> > > > >    #define TRE_SPI_GO_FRAG		BIT(26)
> > > > >
> > > > > +/* QSPI GO WD0 */
> > > > > +#define TRE_QSPI_GO_FRAG	BIT(22)
> > > > > +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
> > > > > +
> > > > >    /* GO WD2 */
> > > > >    #define TRE_RX_LEN		GENMASK(23, 0)
> > > > >
> > > > > @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
> > > > >    #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
> > > > >
> > > > >    /* Scratch registers */
> > > > > +#define GPI_QSPI_PROTOCOL_ID		9
> > > > >    #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
> > > > >    #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
> > > > >    #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
> > > > > @@ -482,7 +488,7 @@ struct gchan {
> > > > >    	struct virt_dma_chan vc;
> > > > >    	u32 chid;
> > > > >    	u32 seid;
> > > > > -	u32 protocol;
> > > > > +	u32 protocol; /* DT client protocol identifier */
> > > > >    	struct gpii *gpii;
> > > > >    	enum gpi_ch_state ch_state;
> > > > >    	enum gpi_pm_state pm_state;
> > > > > @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > > > >    	u32 id = gpii->gpii_id;
> > > > >    	u32 chid = chan->chid;
> > > > >    	u32 pair_chid = !chid;
> > > > > +	u32 protocol = chan->protocol;
> > > > >
> > > > >    	if (send_alloc_cmd) {
> > > > >    		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
> > > > > @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > > > >    		}
> > > > >    	}
> > > > >
> > > > > +	/* Translate the DT client identifier to the hardware protocol encoding. */
> > > > > +	if (protocol == QCOM_GPI_QSPI)
> > > > > +		protocol = GPI_QSPI_PROTOCOL_ID;
> > > > > +
> > > > >    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
> > > > >    		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
> > > > >    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
> > > > > @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
> > > > >    	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
> > > > >    		      upper_32_bits(ring->phys_addr));
> > > > >    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
> > > > > -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
> > > > > +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
> > > > >    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
> > > > >    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
> > > > >    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
> > > > > @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
> > > > >    		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
> > > > >    		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
> > > > >    		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
> > > > > +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
> > > > >    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
> > > > >    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
> > > >
> > > > I can't understand why need put these control dwords in dma engine drivers.
> > > > Suppose it should be prepare at slave side, then pass these information
> > > > at prep_sg or other dma APIs.
> > > >
> > > > A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> > > >
> > > > These implement is also many years ago.
> > > >
> > > > May use struct dma_slave_config's void *peripheral_config;
> > > >
> > > > Then use new API dmaengine_prep_config_sg(), which combine config and prep.
> > > >
> > > > Frank
> > > Hi Frank,
> > >
> > > The GENI SPI driver already supplies the peripheral settings through
> > > dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle
> > > setting to that existing interface.
> > > GPI hardware consumes these settings through CONFIG0 TREs, so their
> > > hardware-specific encoding remains in the GPI driver.
> > > Converting to dmaengine_prep_config_sg() would also affect the existing SPI
> > > path, rather than only QSPI.
> >
> > It becomes more hard to switch after add more options. Convert is not
> > difficult as what you image. Try it.
> >
> > Frank
> Hi Frank,
> Understood. Are you expecting the conversion to dmaengine_prep_config_sg()
> as a prerequisite patch within this QSPI series,

Yes, create a good base firstly.

Frank

> or would a separate series
> be acceptable?
>
