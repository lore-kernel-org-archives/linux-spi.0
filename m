Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994677;
	b=f0ftlUabshgicYdjZsqYjHb0cgKHwdMKQZ3kpjgKbMK7swSFIsper/0V1U4IAB367+Vt
	 dVMke3aYAVt1IFTcBt2Z+LCdF0JkJazdxJdStcY1ZHhVa6Isa+AKi19MiO/5gXhuF0A9f
	 TkCTdljGP5Ll6Hlw79fbkFC2WNPRyDofl1F3JckFfLtG20c2h9OlDVTA0A981MsQgP2jz
	 Qq6JD8HJBhnd+IU0jKZUXwtXk4htDcpPTZK8Gfjask+ZSKUorn8Aux3pH4tznTpbtUgZu
	 fCQSOvRUbemVxYBFmBc9B0mMMCan5GTLa+awQP8kW7QGHRYdyhPt5UfCJgZUPWENYwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994677;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Gf/+v80JyoY2z/j3vWEBtzsefshjWAF7ilsqLk9NH9I=;
	b=lR0AxhY6NL56X5+2SCd5xBol197xIgDBbThRXuH9YzprqqNhv9vK4uX9zYzdXtFh1PLi
	 rcSMQ046ICz6g1pH0L9NYPZDb3nZufL5wfXATwkN7SQMmSjjejCN4J+mhgPSyosg+NxXL
	 tYEvxA91RO3/gZPGYgCZfm8q7P643HCCjHIYvg2IqCKUQqvTuUEPbq1B4HPmDdE9enOL+
	 BZZQyW4W7TEDsguLWBBpc/o5TylRnfcrtT5ZNorPgPv9TnABSqWVghuzsZTdqOP8sYuUd
	 lU1nk3/Yw0R2r6dkCaknPsrT7u40VhYQtrVOcQRNCWp9JNavIeur/apG7p2qWn9ZhEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yx7mGHPJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010057.outbound.protection.outlook.com [52.101.61.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4792606A31A;
	Fri, 11 Dec 2026 13:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yx7mGHPJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JRwKR5mKzH4j4APOgF1P8oPvLaTKmPGqIp38Czn4cOEBPFsF38/mESSLt4cml20zdmcCQ+IA2+2YDnCK7l1MqpPGStDTqme97pp8wysb5ctPh6xR6jlGhf1fBm7vwh7JLueefPIW/YEnPR1/2WOFGksUjvqDKsJW0Be1MW6AtitEmVmL19t/Fo4e3rv/5Kasv8pa0dvGiujAXhLHnL8zD1axgaC5GiFwqsWKNp9jRWqGg+Ea0j0yf/TeaD8LrMWBRE3ivupbwvhEJdc0xaQM6MVGQBOrKBao/4S9lArA/LOvv4iwrUApqbGsfy6JekZ5vya3UvmtmjOYTIWyjZKOQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gf/+v80JyoY2z/j3vWEBtzsefshjWAF7ilsqLk9NH9I=;
 b=Jxexbpe0dHpVraYUtSmZxiUtXTijEtFBPKa0bFFPw7iBkeDsiVT9rzvVYiLuni+rYTgxJNwsqjWvZXOgG61yCz4yEKoxtZ1uktXuxu+qyqdr3SdK71GLDumw3iZoEVb01UkZgZob/lUJdZgnBoZazrhBmJEjukYXfto9CGCGMN1Hi/sWrUW6Lnu+4nM3HvQjFSfiCxAOIAWYGsuEhOAjq9MJPahKY5FG10EN+dA06hCB363G7ObfY3cuSUf1Bqwm5s1RwMm772R+c/Vpc915xHoCLkHh2/3kIQCddWOnca3+oDCwMCRh3PiM+WTtiGzVpPYRUXXfZWFdmQGLsdi6Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gf/+v80JyoY2z/j3vWEBtzsefshjWAF7ilsqLk9NH9I=;
 b=Yx7mGHPJxjgYzAcl6qMHo6tskwF6f66o2LWxEWEn2UOYowk3G5lxCr4as6GmAUdur03QfwTNNQ2qJmeOAyyE+TvyET+jgSdvjSFOkJV6q0kDJKaLAUxZd0IJkFu4XJDg22ziR3Gp9d3VutiEnmG8K4f3HGN8I9A7N+ICbuvNm68=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by LV8PR12MB9183.namprd12.prod.outlook.com (2603:10b6:408:193::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:11:11 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 13:11:11 +0000
Message-ID: <28ca4175-904f-459c-87e2-32929e7e0f0d@amd.com>
Date: Fri, 11 Dec 2026 14:11:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.10.y v2 0/4] spi: spi-zynqmp-gqspi: fix runtime PM, then
 stop on shutdown
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: Itai Handler <itai.handler@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mark Brown <broonie@kernel.org>, Marek Vasut <marex@nabladev.com>,
 Marek Vasut <marex@denx.de>, linux-spi@vger.kernel.org
References: <20261101163154.2274099-1-itai.handler@gmail.com>
 <2026-11-02-1-daily-reply-0011-spi-zynqmp-gqspi-5-10-v2-hold@kernel.org>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <2026-11-02-1-daily-reply-0011-spi-zynqmp-gqspi-5-10-v2-hold@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0004.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::15) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|LV8PR12MB9183:EE_
X-MS-Office365-Filtering-Correlation-Id: 817a9ba9-b406-4986-3a9e-08df578839d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	I3fGeFY/3vPAjutw3JERVleHcTs+SlaYn1BcKR8D4ZAskOwNCBbEzCQlICBzR94MelH52BrcF5Gy/QeGW53XAYfyF8Fpd4DArBwK3PF8uYreWZaXZhgKm12xYMsbzjhWc1b17JYvhVDwxNep3aqT2kwOf106UaYeygHI2XgjkKMVWJyiRHGitbXeJRBGM3D1ZZ1eHj4iG7JG/N90gJZBfNY83iOj8WQm1Vd/Vt9zOYSqdl0Wlc7RDobh6blfShZkk6URxi1FvgeqcgO8JF6q8Be23GYPUtojxtjyWYxZNXf+6vI/YDbLDJ8IjQMpP2+1HvlPC3Il8CIzakl1Pj1ZybRYk9CCRgXxRTy0o4ObcbeGsKAqM+EU4nZG9blPpXEgmmzeUmck+QJdCtUGldDBEpRQpj+vwh+vhCt6HKeV3kH9/KppXmuqwwLOtZ1VsbeVEWUfW2UWMv2QNbQGiiPKOWk3cRwMGwMOi5TIhdrZ2yBz/4so5xGfW53qbmtyFYM8+9GrqfN9P2pBbLHpai1dgnfcXT8x2fTLNabZh3ndulR1WyYonv5i0PSeY62yPHoFugNwe3zXSMlOu3KCwrtWIZci4MbTtUDn+Pwvgm+GEMnDmE8PaBID51QdsTK0LulggkModUt6jF4SszMaTdHmn/QFM3fN2tI/l8XAHQp8U1g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UVNXcGhYQkpsQlBkT0JQTjV3eG1qYitUSmFJOGRzLzBUUk5ic0JZcS9naDND?=
 =?utf-8?B?RHdJVWxLaW9jNmcwWDJ3bUNGNzdYQWFtRTE0NjYyRlBoWWU0Vk5hZUMzYUI3?=
 =?utf-8?B?YnNjd1RTQmpHNDJXNjU5UjNSSEhtQnR2dFhwRjJZMFBtcWE3alFQSGMrcUZr?=
 =?utf-8?B?bEVubzF1SHQ4Q1Ria1I0alR1SnNrMFJIN1lDTjFHUmZ2aFJCcG16azZuOHNu?=
 =?utf-8?B?SitUbEt4dXBWYTQ4OG5nM2l3clZpdCtVNzNaREVxbngxaVFpc3EzVzY1Z0pl?=
 =?utf-8?B?WmNUOGRmbEtNd3hwdHJnaCs4Z0NUSVBqOXNEcDBXN3VzVG5aOVk0cjRiUmwy?=
 =?utf-8?B?blVhUjNGQTlYNTl2S3I4enVpNWFYRUc4RDR4NWsyNlJkUzNsdEN4MnhZbEhx?=
 =?utf-8?B?ZkVMKzEyT0dEVlpQUGxERUVIT21aaWdYTDNqVnRwd0ZXdWZZZUJFQzJSSW1i?=
 =?utf-8?B?VG5qNlhCWWNiWkF2UkZIRzI3aGhjMitHZzRMdDlVbXZJUUF3NzBuQ2gzOVpZ?=
 =?utf-8?B?RmEyVDR3a25CckZ6RU9jSmZsN3kyZTg0OGZSRHZzeWovT3hRa3RCYUlsdksw?=
 =?utf-8?B?bVJDeWMwSnFCYWJYczNNc0tBNDNncjZkTE40YVBjbmpxSTB6b0Rabkx4Rkpq?=
 =?utf-8?B?SERQdEFzd0hheHJlUU5CYzVXS1dFMkMyLzJUbU8rVXFMM2ZTRVNwZVV5N2hU?=
 =?utf-8?B?RVp2akVNNnl3SHZwTXYvSUZuWEFZZnJyeXVzS2EwOGoxM0d1VHVHQnEzMVIv?=
 =?utf-8?B?VXRXeW8veGdWQU1FcDBDNTJNYTNycWI2ZDVQc2lqdFRXYnBoNGVBaFd1T3Z1?=
 =?utf-8?B?Tm1yMkNFNmtTNmdEZ2o3TkE2blBpQk9TV2hjN2lVU25RSlRZVTVqR1Z1OWZ1?=
 =?utf-8?B?MXJRM083M2RXK21RczJnRjNHNG05dytTKzc4dE1vVHpOZXVIeVFRLzgzWG1T?=
 =?utf-8?B?Y2VUV1lMcjFjVnVBQ096OVBiN3A0QlA0b0E2blB1ZmxHZWt0aVZieE94bUJJ?=
 =?utf-8?B?bFoxYUtFeUxVZVFJZ3cybmMrcEMyQjl0cklCNDVMSStURkxjajUrdGVxOWxv?=
 =?utf-8?B?eUdXclJsR2FSdEN2eGNFUVRqYWRiTlhUOS9nVHB1U0djM0V1YVRReVJSd3Qz?=
 =?utf-8?B?WmJrNU5tVUF1aFJTc04wYmJjTVJtbE9oNHR4WkFUcHk1V2NtT3NHcmhBd1pz?=
 =?utf-8?B?a29NYnJ2bHVSSEc5QUl4TnZLR2M3RGlWdm5zczQ4cllCVFB6NWpsbWVRWmhn?=
 =?utf-8?B?ZkhWVUM2a1c5ZDc1c29KUEc0ZU5yZFBZdFNnVmJnZ2ZRdkVFaDQ1dVNpendH?=
 =?utf-8?B?K0ZMcGdQRWZTL3dlUEt1cjZOdk0yOVFLekRlOFVYNms4OUd2Z2JnR0pZZGxi?=
 =?utf-8?B?dk1qSi9GdmZzanlBMHNTWXRUZ2hXclVSNGMwQXFvVkpvdWFQMHVneUdJZ0ps?=
 =?utf-8?B?WHY1STNhdHNxM2h2V0JBNWNQWU5KVVRXR3QrMlZaUzc4NUtreVc2MDBHaUZt?=
 =?utf-8?B?Qm1GS08zb0Y1TlRZRndEWHJ3NzJiL2dBaE95TUdIYnUyQjdxdVhySnJVTEd0?=
 =?utf-8?B?QktncndpeEN2Y0JnVlZFYUVWWFRGNEFxR2RLMFhrU2gwTndseG8vbWxBWnh2?=
 =?utf-8?B?OUpZK1k4NnE0MENXU1FZUkFkenR3dytTWlFsdXB1YXE5OUFoN3AvbEpRSGND?=
 =?utf-8?B?TVNIRndVWUM5eVEzVFY4d2Q3YWNTUnNxU2xxcndxT25TQVN3Vkd1SUFHYUIw?=
 =?utf-8?B?S2trdnRoTFVUSTh3YmFseTNRTUppR09xUDB2TUNwckJDVGlGZEFJVWZxS3ZP?=
 =?utf-8?B?R2o2UTJxaEh0bkxqVHVZRXRjUFQrM3R2RmIxblJvR1djb2V5NUNETnJHVitL?=
 =?utf-8?B?WnRzTWx3czJXZGE4TVoySVNLNkQ5VGVmd3Q3UTlzb3N2QnZGdUsxMENvSkJv?=
 =?utf-8?B?bHpma0lnMEJwVW01dEsxRE1FMW53Qjl2a1F0V0duY05TYm1JRllFeVJVMTFy?=
 =?utf-8?B?NlpSTVlYcjdjOXdlN2xXTVNqaHY5Z0J0U1k0cVFPRW5nZjFaRTY5L1IxVnNl?=
 =?utf-8?B?YUR1Q2Rtdk4xSkdpVWoxeHJwS1hlcHFzaUxmYnB3Q0VSbWNrckt1dEtRU3l1?=
 =?utf-8?B?WU81NzZlUUlNOGV2QVVtaDMxa2lsQU1kNE9nL1ZVK0lXaWJzc0xsNitNOG81?=
 =?utf-8?B?Q01FVm5PVytDcGU1MW5ySUZYaUx0MXNRckJLQzN3bDRHYUtxVUs0QnQ1M0R5?=
 =?utf-8?B?NkdYUnpHMUdDNHFSNXVBT3kvcnI2di83SFU4VzVwVEI1L3VkY3ZxN2szQ0tF?=
 =?utf-8?B?MXE4TVFRam8wREw3bUNYMnNlUXJNSitZQ1laWjRTUUpSY3RrU2dIdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 817a9ba9-b406-4986-3a9e-08df578839d9
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:11:10.8783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fv2Sj2PfMNb/fXZeVaSUdHtoU/TVbPFETByNo782Y52NihsVOoobA4h8LZNFW4be
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9183



On 11/2/26 16:33, Sasha Levin wrote:
>> Marek, do you remember which platform it was and how it failed? If it
>> is still around, could you give this series a try?
> 
> 1/4 and 2/4 are the code that 5.10.199 reverted in 1ceaf0d3a883 ("Revert "spi:
> spi-zynqmp-gqspi: Fix runtime PM imbalance in zynqmp_qspi_probe"") and
> 649237ccf440 ("Revert "spi: zynqmp-gqspi: fix clock imbalance on probe
> failure""), and nobody found out what broke.
> 
> Marek, Michal: can either of you test or ack v2? I'll queue it once one of you
> has.
> 

5.10 is EOL and make no sense to spent time on it. Sorry. Do upgrade.

Thanks,
Michal
