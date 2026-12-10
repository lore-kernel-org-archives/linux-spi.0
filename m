Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893687;
	b=FSnLsxsmWsil4EDHvX1BXcMyFqUOG0zo6D396khZ3hdBjTZivAnhOG2M1A4/zDF+ImQc
	 6TFB0SBBV5G7JiRqZJ8ryDLmXv6vd2RtEIryeKK62v73wkuGe1NfUwZQF2yShwH9JWHh8
	 0+AqBrXUThE5yvNWyTP5vcC03sACaVdoolRk4RVDBV680NAJavkUeEednAwEAKmZyzYIP
	 JLzHzDwyPPWHQtjM3/0oxvftHir/OcDBUn9KoHqbGSmpwSmyDYeHYDT8334RvDWKKPhkD
	 hgoGWXl5yLR1+jSUZ5b8qW8gF6DMiGsRHeSHO1yiiIyp2nso+OkZp3C5D5E3c3BM6VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=V+ISXT2LFM6XogtIkdRy+f7ZwdAGV/UBmWGPG2aMf6g=;
	b=BDQbclMSFR2rCR8ihz5sOdoq/cAk9I6ulGz//ZFpRliT1UjNe7WR8a4m1EIvbebtqonc
	 hcToVoaKzvLsg/r8Hf0vRYRPO7pxLsWTS1ruzrqsJLd1czJas49k3yk3b2xHIMPytLIb3
	 6g30m5F4PfQa7pUKfDhrG0HUtc41j9TZPCsnMLExE5McuVtLpSfcqDycKs+LWyAj4y/Pw
	 rxzk/MvB1rbglNOfb4dqhY3etZ579WnqZwgsfgoXwBcMgS2mjNkKVQo9Z699jHquptWGA
	 7+7kALLMZPtWBSPP7Z55+ZS2e27DtAVBSoxquDDVFM9FNXnjqaj5BYJLaa6kNXv+ncA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=x7dESA11;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=mQmvpje7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37E8606A31A;
	Thu, 10 Dec 2026 09:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=x7dESA11;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=mQmvpje7
Received: from pps.filterd (m0150244.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA920tS2725941;
	Thu, 10 Dec 2026 09:08:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	jnprhpepp0429; bh=V+ISXT2LFM6XogtIkdRy+f7ZwdAGV/UBmWGPG2aMf6g=; b=
	x7dESA11u1fnIh8uxdtXAG+ujH31zYfM07+KYufuBz95VpJLlKjXWBsqbbemCJgG
	OIfuKwqYEJ9Me2sW8AftX2OxIJWgbQ7oDXIDlmDLIIIDgD93wTutPV2S8vdopxDs
	/CrRgQObF1eqsahltbJos7fnp4oEgzO6gJ6ii8wCDjMLP/FrbC7yxJJgSt7xM+BV
	RwXOG0GYCkZ2CHLHI30V4scXm/sWG/3Jg6piPhhs3BLeU1sXSLSWkLVoJuEHd8UA
	Gi/LufAcQhG92UmoHEJoFBUwOQVUv2rUA1696exHx9UEbovMcculyZauUsk2Es5i
	w2DS4EXOca9WO6tffwTkAw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012056.outbound.protection.outlook.com [40.93.195.56])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jfjvhw53j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:08:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IwudvH/DkJywo4R8Go/mFwEz3V85J2V+OKjWRRMkDzJ21UUjAF/UvbVUNSDIMpLY1DDtIhU53GW4hs2nXjy5JGeUZuIoMRpdlxRLDOyKzDxe4gGsmJsqyrDICBbf8ohxSlb9zCroE0f9ctw7co4caB9oxDeCvP0WWAeFs/rRG4lBUadZmT62YTiO38qXa8tddVxUS0XmMT8I3RukIXNqRsfwnTFmTBKCcBdP2vjDZ+aL7oiuH6zfTIU0Dq5aQAkRhBiT0jqasJvFu7HN1i+AkHHUeKcreC/1W4rmU2ivbHyunqfJIODUdnZ8f2EPCTonnqiiFHgw7XyTbjRwZdR7JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=V+ISXT2LFM6XogtIkdRy+f7ZwdAGV/UBmWGPG2aMf6g=;
 b=jVNaoQPs4YQ8qy9kI3Pkk4KUHK1PWpjkbQg43f2DFskqaECW3xN1gTEBURN6+TH26NGphiH6nHfUbwwf4eSE6K5p+E+bMg5y1S12iCD4au4PUMXOcrvrTDL6d3Cn+TrMLk/nJ/dC11A9eYpCYB6YK9Og6+zUNA3XuX2/V1eVmboh8mXtB4YQnjH7YALv5X9lIcQIRHhUH4aHpZg6cLQ4U1RhqV1CC8YfsVWGKDtHcmDwK2pY7hnZF+ZdYNkazBP7IPYHPY8bgBfPkHceBKmwRQRcZq62SHUgWygTMUN33sUAilXYSqI7L2V3/EeEDLFQ4i046Gb2ZoHGv++Ll++dKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=juniper.net; dmarc=pass action=none header.from=juniper.net;
 dkim=pass header.d=juniper.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+ISXT2LFM6XogtIkdRy+f7ZwdAGV/UBmWGPG2aMf6g=;
 b=mQmvpje7ZmP2X3hsJjAvIedzu+MRmzC0KsR8Dc6BlzG/Yh9EaQHU0FQk6JuvKXnYftEMdHYe21EUgBB+6kH1JlDPVTU3Teo8mZX8nsiGcFFTwDvC4HM04MwTcoasYN7U4peZgBLOdt7JwjEZci5ILg5B0/vhc/4g8HFL++kA9kY3+CKLJJeOCObLJS7hk3DwQcEH1GqOOLyQtDPAG2yGK+HMzgZ4k46VSL2LUbEjfLNFZSWGFLRpIpzlU7mM5Ofywt8vJZOOWxBxIUeRbOLRVJDIryP5T9yB0UNP1CeARzDXHDThXOX9y/rmfQeWqVLZkqH6QfFXRpdcXEpcfP5wqQ==
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 (2603:10b6:170:205::7) by CH4PR05MB038972.namprd05.prod.outlook.com
 (2603:10b6:610:51f::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 09:07:58 +0000
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78]) by CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:07:58 +0000
From: Debjit Ghosh <dghosh@juniper.net>
To: "broonie@kernel.org" <broonie@kernel.org>
CC: "robh@kernel.org" <robh@kernel.org>,
        "saravanak@kernel.org"
	<saravanak@kernel.org>,
        "linux-spi@vger.kernel.org"
	<linux-spi@vger.kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v2] spi: serialize OF notifier device removal with
 controller removal
Thread-Topic: [PATCH v2] spi: serialize OF notifier device removal with
 controller removal
Thread-Index: AQHdiIXzHlGUPNt7FEOQHcWKghjWmQ==
Date: Thu, 10 Dec 2026 09:07:58 +0000
Message-ID: <4228AF25-46A6-45D1-A8D7-C8E6769C3636@juniper.net>
References: <20261129205008.25212-1-dghosh@juniper.net>
In-Reply-To: <20261129205008.25212-1-dghosh@juniper.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=juniper.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CC6PR05MB334553:EE_|CH4PR05MB038972:EE_
x-ms-office365-filtering-correlation-id: 1ae94c45-546a-49cf-0fe0-08df569d158e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|38070700021|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009220027099003|261021135927099003|261009221227099003|261009221727099003|261009223027099003|261102123227099003|261021123027099003|261009223327099003|261026140227099003|261028144727099003|261026121527099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 8bVvrwFfWtn8rlbBYFBf/hy6Thi5EJtX/rr5EmyL914NYvyfzcY7lU307cG+CPL/HAbvas6AoHO7H8yrppsEVXbAGi4FPAaruZLh3Oi/nUw0Lnmh8PMHaFDSqYm2kWAKum/n42/xAFNOMnRipyJjbMWv42CztFtG9D9eftE1j136ZqJe/GyaWi8x10O//11bGRAxss/3pCTxShtDtUFUl/++uh40+6Wbt4HFReRkQUtXjDApAevmbagc8V6UJ1DilRxfVXoAcccsN4FqFGE27roIYUoLcDT/Ll1nDo6KuHSv4YgPWixs1ix1xMsDlCTMMDTGOxugG7yhSqHPnRvBbHde4ZBk2inEF5z+P7WNeqdvhUCVwdvXXCLTaT9qgazqRQ1BMfd5zuvOSfXE/wrDWEY/ievv+Nsb9HtZbmmchGza7KHD8pXtvS7VGnNxgEt6JhcdQ098WCWPke5KjueeVDB3W//kGfwpCNx5tPcr3AQ4pWJc59iBmRrHj77w3omUpW3dIO3PRvRma1x4bZx07jCh5brMidBJeeTC1kdN9yMwCi3Re2qSa6qFc3SuoCo5ZFB2d6f4sAmbXG9PGfQvXpTZkzi2PUFPSQAHF92/HUvOZopZ2xcsqqzaVhrm5SlYPi+uIjbFGWNiNWQhLV/k7ppP84VptlVdawq6BKSCzOY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CC6PR05MB334553.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009220027099003)(261021135927099003)(261009221227099003)(261009221727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261009223327099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?d3R4NTlab2JiWnZ2VTYyaHNvRDhkN2hGaXdrVUtZclJZaGYvVXVwSStqb3hX?=
 =?utf-8?B?ckFXTE4xeFlscTljZnViUFd0OGFsUUxaNEFDTEJ3Y3pBblpCNnBoYVF3bTZp?=
 =?utf-8?B?YVNzN3RRdzZxL2pJLzB6aXVLQ1dQOCtSTVVsRi8yZkFmSUZIeHFGNWRTUGhi?=
 =?utf-8?B?eDlWVFJDMmZYaU1reVhkQ2dGNHgrQ0Frak5wZjJCYnJnc1RxUkc0ZlI2TWty?=
 =?utf-8?B?VEJIczdYUm0vMTZRRnRjakVFam9kUlI0b1IzcTFBQmowaXl2Rzloc2U3dDZP?=
 =?utf-8?B?Z3prTnZnNHF3d0cvT2IyMGVGa0NOb0p0dHFadmZBZ1lYOFdmS29TeGFQQkIy?=
 =?utf-8?B?RmpWaHZIRFdQb1VyUHl4NDIvRGVnOEIwYldrN3V1Z0JmMDdlaFY3cnVuWFl0?=
 =?utf-8?B?YUphNVZYdDR6cjVwRjF6aFRRNERyb1RoaFhaTHBiWFlST1hmeDFVRXI0S2hv?=
 =?utf-8?B?SVMrQ0VWYjdOb0ljcm9QV091cmxSNlVyc292bGo1Rmc2YnFucjRjWUxHT3JV?=
 =?utf-8?B?U1lLOXQ3Q3puWW1Vb1dqQ0RIbGhmVGZBVXB4akFLRk1xQUhkUVdXbWtBckdo?=
 =?utf-8?B?OEJNc3NnMUVhc3VFOVp0WUZVc0U2aHdkVnovMjRyYjZYUk1rSWVFREIxMTgz?=
 =?utf-8?B?S1IvY1V4YmJRb2dOQVhWRUNLbkphUlNnYnJiV0VpYWJ3TGd2VVhyaWtTQXFH?=
 =?utf-8?B?Tmc4NHhkSGIvcERKRmJER2lDbVRpZlhNMUdodE54c1JZdmFKOEY5bXh5VElv?=
 =?utf-8?B?OXBRdnFjQ1hkOWVSek1US251clV3QjR3anYweUxjMkM1Mk9zbG1jcUtrUytT?=
 =?utf-8?B?emxMRXkwank2ZDZ1ZlN3UE1VODFOOUwwMnJ3VHVOM1VvcmUwby92UlRhZVJV?=
 =?utf-8?B?Q3IyWVVjQmo4Zk9vb0lGY0x6ZnpvbkQ4NlBkUTh0a1ZnYmtTbE1IT1NLUmty?=
 =?utf-8?B?WjJOelI2djM2Y2lZWjFlMmx5SFJ4VjVEay8vTGxUNUZoZ1dpdkNSblhJZUpt?=
 =?utf-8?B?WG41YUJMQjdlS3BrWExmUXVHVUJ4TzA4S0dkMnhjT1V6YkNreHphS283aHM5?=
 =?utf-8?B?S3hKc2hicllCOFdPSGIwOGxkY2ZLYkFodGk0MDlxYnNWcm0rNFhDTkhFV3N6?=
 =?utf-8?B?TGd3SDNYNlhGbGFubnR1RU1oZXlTR0xvNjYweFNpOUZIRlE1SGxKa0hPWi9j?=
 =?utf-8?B?VEowNEdyZ0l1WEVkZFBiNWViMXl0UGxIaFlaSmk3Uis3bmpxMnBXbklpc1Z1?=
 =?utf-8?B?Y2VUamRYT3hEemVROGVON3llMTc3R1J6dFhPYTlhQXN1cVhMMUhTN1dDQjJB?=
 =?utf-8?B?cW5hYk5vMnRzUlk4UGZiUjlIRmRLSkVqamZNT1BRcDVodlNacGVldnQyRTdQ?=
 =?utf-8?B?VHEzRm9pSXJud002dmJicEMxZllmdHRrTko3b1lMYi95V1dja09CTWwwZ1N3?=
 =?utf-8?B?eGxNNmFHaVEwU2RmNXVzV1FSeDQ0ZFhBMTRnWmRaK09pa1BQSGRqQWZwU29u?=
 =?utf-8?B?MHBFNVJUbm1tZkNlKzVvT1RqZ0pvRzdkYVJISERhemQ0bFlIUFJsSCtsdHMr?=
 =?utf-8?B?bUhOdi9JdlNZWGZ3ZFNSZHBxOFhSWjVqMHJXNlJrZ0xmWHlvaGEzWW92blpt?=
 =?utf-8?B?SUJqT1AzUi9OWndTcVBJc2RxQ2RXVS9FV05hSnR5MktIQUVTaUZzWlU5djFC?=
 =?utf-8?B?aDNQZXNjQjdEOERSclh1czJsYzIrYVd3QTlta2pTMGVHM3liVjRIdUFsZjZV?=
 =?utf-8?B?VERXME5ROVg3TEUyMFgzd211Vk9EZjlGNWdvZ1Z3Skp3Yk1DV1JqR3F4SkVH?=
 =?utf-8?B?QWg5VXVPK2NvU2E5QkdwWGtLT2VhVkcrWFJucDFDZXRjVllFdnhBN2ZlaUxy?=
 =?utf-8?B?bG5qemR1bDRTQnVtZzlXSmQ5d3VJSGp6WjVmbzIxVTl1N2p5a28xMFlSN1JV?=
 =?utf-8?B?RS90WG9wWitpRmt5aXhqNjJLL2dLRVg5NzlxY2xTc1Vma0M3U2Q3blpVUDZt?=
 =?utf-8?B?bGZnY0hvakIxRTNIMmJ2TjBiSmFvUHN4Sk0xMHh5V3huakVaUWN3dUJ3QVh5?=
 =?utf-8?B?MlZ3NjlDSXdKWjZyQ2VxVjNaREQwSXgyb21UN2JUMmtzVEFnclJBV0xDMWV2?=
 =?utf-8?B?d0xZSXhKWXZodUxHamx6MHNHdWMyaXVjQzkxQWkvQkRzUVJTblZWQkEzQmNx?=
 =?utf-8?B?MUNGSmdkeE9jRnRCUUp0MnlieHQ1WVpLNXFZTzdsM1ZWOGNydy9SbVVQbEJZ?=
 =?utf-8?B?d011a3QvS3RySFQvQ05Tc3pVU2JmRzlaS3NBdHh1aFZOMExFTWNwOFl5Rm5Z?=
 =?utf-8?B?Y29UMVlCSDBTaHFhb3NKNENwSEw3TW82T21IK2dFVmlGZzNUQ21QUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9F9A7C3B05611E4ABEB9CA41600AE2D9@namprd05.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	LXtR9JUND0nK8f38IS8P8Kl9rE94DwkfxYAjDdlDiwcLMtkAF9X6uGd9vyb97Y9usdcqIwUxahQbjsKPTKKikYrNMBdR8QtCkQYNLVsQpscDIShIz3hAUw0HkWh03GFtgEj8dyYXsJ7Si6Mhv3gNRRDWp0IeAfPd/2tjTFD/16/32ybnBBEaGRhnoqti6D4QNuESZYkkLF7wIbae0SazFpXGn7IMu9lK/AYS+9xpGMka/iQQa6LDWbZf4491ZVxw69C0Fsq7kyl/XMubMDkZCCV7f6YMWL4AH3Ohj5lNYIskBIlUsZi8tsfuKYLbmO50VtvV4fPI72Z6sYV3y9L0SQ==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CC6PR05MB334553.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ae94c45-546a-49cf-0fe0-08df569d158e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:07:58.0875
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W7mxTvufHYjqe7FtExChF3UJ2Zwnl4eLvqmvLkofgLYX2KbQys5ldLh6UXK+sbauORVuaWw5YuI9C4envFxb7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR05MB038972
X-Proofpoint-GUID: wEzt7uvGX3pFM6bOAH_v21zDGUgigQ-P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNiBTYWx0ZWRfX/znHllYUTwTk
 BdmU5uPjzO2vcj1R5GgtAVHI0vdfODsYaZaKYjMSDrWI+dLS5T7XXeBNcXzZy0NnTgK9L/lFmXo
 yvqYsRnxi0t1b9bUgUZDNRTHlHTaPms=
X-Proofpoint-ORIG-GUID: wEzt7uvGX3pFM6bOAH_v21zDGUgigQ-P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNiBTYWx0ZWRfX+zDWDeuAe6bB
 M/GlqfV/bOmMGBrRYRSvr0+lpG3LTPhE5tmILfmB0fxz3HHycl0dMwHxErNw+PCHmXbmeAv6p8H
 sq+/zGpYyYrXD0apslV63zm+6Zvrn7d6kclU/O4y+rgpvY1tEjjisKXC6Uy4brJT5OF2klO8t16
 ApcRRwQ7xBwYBk5yeG4gJuuSW5wcCzLG8x80hSm0DcBGONOJMGGN74u9UIbUH2LFQVai+uryHYw
 3908SiRUBzN1iEHl4paG+5OxVz5mxnF13Pv9BvCopEZbE6Jr5HAJtg2w86ExGUsoU/u1xglHbZf
 U92EGlNoPq55lDfzR3CHqRA1gg1BjZAzsp4h+N2PHPjPmM62rtUiNV6jp5+UNJMDADh1Q0XoQDE
 1Badg5FKg3Kd5/9tPByLK5TLMvgxrl7Y1iC88JC6Xl71hY4Fl7sVGvhiZ+4yRIw8Bqx5JRNQJnc
 T0wQvNl732r/a0N8xLw==
X-Authority-Analysis: v=2.4 cv=Q+xHcI2a c=1 sm=1 tr=0 ts=6b1a6bf1 cx=c_pps
 a=3QgNZYwUpJBVNtkd9Eusrg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gQcMVamqm3wCPoSYhaRC:22 a=k7r4yCLl9DVLXMiQTbtC:22 a=VwQbUJbxAAAA:8
 a=OUXY8nFuAAAA:8 a=MvuuwTCpAAAA:8 a=E9rpRFMZcnJl1uBaL_8A:9 a=QEXdDO2ut3YA:10
 a=cAcMbU7R10T-QSRYIcO_:22
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100036

SGkgTWFyaywgDQoNCmZyaWVuZGx5IHBpbmcgb24gdGhpcyB2MiBwYXRjaCAtIHBsZWFzZSBsZXQg
bWUga25vdyBpZiBhbnkgYWRkaXRpb25hbCBjaGFuZ2VzIGFyZSBuZWVkZWQuIA0KDQoNClJlZ2Fy
ZHMsDQrigJREZWJqaXQNCg0KDQo+IE9uIE5vdiAyOSwgMjAyNiwgYXQgMTI6NTDigK9QTSwgRGVi
aml0IEdob3NoIDxkZ2hvc2hAanVuaXBlci5uZXQ+IHdyb3RlOg0KPiANCj4gRnJvbTogRGViaml0
IEdob3NoIDxkZWJqaXQuZ2hvc2hAaHBlLmNvbT4NCj4gDQo+IFRoZSBPRiByZWNvbmZpZyBub3Rp
ZmllciBhbmQgc3BpX3VucmVnaXN0ZXJfY29udHJvbGxlcigpIGNhbiBib3RoDQo+IHVucmVnaXN0
ZXIgdGhlIHNhbWUgU1BJIGRldmljZSBjb25jdXJyZW50bHkuIEhvd2V2ZXIsDQo+IHNwaV91bnJl
Z2lzdGVyX2NvbnRyb2xsZXIoKSB1bnJlZ2lzdGVycyBjaGlsZHJlbiBob2xkaW5nIGN0bHItPmFk
ZF9sb2NrLA0KPiBidXQgb2Zfc3BpX25vdGlmeSgpIGRvZXMgbm90LiBTbyBib3RoIGNvbnRleHRz
LCBzb21ldGltZXMgZXhlY3V0aW5nDQo+IGNvbmN1cnJlbnRseSwgd291bGQgY2FsbCBkZXZpY2Vf
ZGVsKCkgb24gdGhlIHNhbWUgZGV2aWNlIHBvdGVudGlhbGx5DQo+IGNvcnJ1cHRpbmcgdGhlIGNv
bnRyb2xsZXIncyBjaGlsZCBrbGlzdC4NCj4gDQo+ICBPb3BzOiBnZW5lcmFsIHByb3RlY3Rpb24g
ZmF1bHQsIHByb2JhYmx5IGZvciBub24tY2Fub25pY2FsDQo+IGFkZHJlc3MgMHhkZWFkMDAwMDAw
MDAwMGY4DQo+ICBDUFU6IDEzIFVJRDogMCBQSUQ6IDE3MyBDb21tOiBpcnEvMzgtcGNpZWhwDQo+
ICBSSVA6IDAwMTA6a2xpc3RfbmV4dCsweDZlLzB4MTQwDQo+ICAgZGV2aWNlX2Zvcl9lYWNoX2No
aWxkKzB4NWQvMHhiMA0KPiAgIHNwaV91bnJlZ2lzdGVyX2NvbnRyb2xsZXIrMHgzYS8weDE0MA0K
PiAgIC4uLg0KPiAgIG1mZF9yZW1vdmVfZGV2aWNlcysweDM2LzB4NTANCj4gICBwY2lfZGV2aWNl
X3JlbW92ZSsweDNkLzB4YjANCj4gICAuLi4NCj4gICBwY2llaHBfaXN0KzB4MTNjLzB4MTgwDQo+
IA0KPiB3aGlsZSBhbiBvdmVybGF5IHVubG9hZCBtZWNoYW5pc20gd2FzIGNvbmN1cnJlbnRseSBy
ZW1vdmluZyB0aGUgc2FtZQ0KPiBkZXZpY2UgdGhyb3VnaCBvZl9vdmVybGF5X3JlbW92ZSgpIC0+
IG9mX3NwaV9ub3RpZnkoKS4NCj4gDQo+IFNlcmlhbGl6ZSB0aGUgbm90aWZpZXIncyByZW1vdmFs
IHBhdGggd2l0aCB0aGUgY29udHJvbGxlcidzIGNoaWxkDQo+IHVucmVnaXN0cmF0aW9uIHVzaW5n
IGN0bHItPmFkZF9sb2NrLCBhbmQgcmVjaGVjayBPRl9QT1BVTEFURUQgdW5kZXIgdGhlDQo+IGxv
Y2sgYmVmb3JlIGNhbGxpbmcgc3BpX3VucmVnaXN0ZXJfZGV2aWNlKCkuDQo+IA0KPiBGaXhlczog
Y2U3OWQ1NGFlNDQ3ICgic3BpL29mOiBBZGQgT0Ygbm90aWZpZXIgaGFuZGxlciIpDQo+IFNpZ25l
ZC1vZmYtYnk6IERlYmppdCBHaG9zaCA8ZGViaml0Lmdob3NoQGhwZS5jb20+DQo+IC0tLQ0KPiBD
aGFuZ2VzIHNpbmNlIHYxOg0KPiAtIHJlc29sdmUgdGhlIGNvbnRyb2xsZXIgZnJvbSBkZXZpY2Ug
bm9kZSdzIHBhcmVudCAoYXMgZG9uZSBpbiBBREQgY2FzZSkNCj4gIGluc3RlYWQgb2YgcmVzb2x2
aW5nIHRocm91Z2ggc3BpIGRldmljZSBhbmQgdGFrZSBhZGRfbG9jayBwcmlvciB0bw0KPiAgY2hl
Y2tpbmcgT0ZfUE9QVUxBVEVEIG9yIGxvb2tpbmcgdXAgdGhlIGRldmljZS4gU28gbm93IHRoZSBu
b3RpZmllcg0KPiAgd2FpdHMgb3V0IGEgY29uY3VycmVudCBjb250cm9sbGVyIHRlYXJkb3duIGJl
Zm9yZSByZXR1cmluZyBOT1RJRllfT0sNCj4gIHRvIE9GIHN1YnN5c3RlbS4NCj4gIGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTEyODAyNDgzMC41NzM2Ny0xLWRnaG9zaEBqdW5pcGVy
Lm5ldC8gDQo+IC0gYWRkIGZpeGVzIHRyYWlsZXIuDQo+IA0KPiBkcml2ZXJzL3NwaS9zcGkuYyB8
IDIxICsrKysrKysrKysrKysrKysrKystLQ0KPiAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3NwaS9zcGku
YyBiL2RyaXZlcnMvc3BpL3NwaS5jDQo+IGluZGV4IGE2YTlhYWE0N2ZkZS4uYjU0YmQzYTg2NDI2
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGkuYw0KPiArKysgYi9kcml2ZXJzL3NwaS9z
cGkuYw0KPiBAQCAtNTMxMSwyMCArNTMxMSwzNyBAQCBzdGF0aWMgaW50IG9mX3NwaV9ub3RpZnko
c3RydWN0IG5vdGlmaWVyX2Jsb2NrICpuYiwgdW5zaWduZWQgbG9uZyBhY3Rpb24sDQo+IGJyZWFr
Ow0KPiANCj4gY2FzZSBPRl9SRUNPTkZJR19DSEFOR0VfUkVNT1ZFOg0KPiArIGN0bHIgPSBvZl9m
aW5kX3NwaV9jb250cm9sbGVyX2J5X25vZGUocmQtPmRuLT5wYXJlbnQpOw0KPiArIGlmIChjdGxy
ID09IE5VTEwpDQo+ICsgcmV0dXJuIE5PVElGWV9PSzsgLyogTm90IGZvciB1cyAqLw0KPiArDQo+
ICsgLyoNCj4gKyAqIFNlcmlhbGl6ZSBhZ2FpbnN0IHNwaV91bnJlZ2lzdGVyX2NvbnRyb2xsZXIu
IFRoZSBkZXZpY2UNCj4gKyAqIGNhbiBiZSB1bnJlZ2lzdGVyZWQgY29uY3VycmVudGx5IGJ5IGl0
cyBjb250cm9sbGVyIGJlaW5nDQo+ICsgKiB0b3JuIGRvd24gKGUuZy4gb24gc3VycHJpc2UgaG90
IHJlbW92YWwgb2YgdGhlIHVuZGVybHlpbmcNCj4gKyAqIGJ1cyBob3N0aW5nIHRoZSBjb250cm9s
bGVyKS4NCj4gKyAqLw0KPiArIGlmIChJU19FTkFCTEVEKENPTkZJR19TUElfRFlOQU1JQykpDQo+
ICsgbXV0ZXhfbG9jaygmY3Rsci0+YWRkX2xvY2spOw0KPiArDQo+IC8qIEFscmVhZHkgZGVwb3B1
bGF0ZWQ/ICovDQo+IGlmICghb2Zfbm9kZV9jaGVja19mbGFnKHJkLT5kbiwgT0ZfUE9QVUxBVEVE
KSkNCj4gLSByZXR1cm4gTk9USUZZX09LOw0KPiArIGdvdG8gbm90aWZ5X29rOw0KPiANCj4gLyog
RmluZCBvdXIgZGV2aWNlIGJ5IG5vZGUgKi8NCj4gc3BpID0gb2ZfZmluZF9zcGlfZGV2aWNlX2J5
X25vZGUocmQtPmRuKTsNCj4gaWYgKHNwaSA9PSBOVUxMKQ0KPiAtIHJldHVybiBOT1RJRllfT0s7
IC8qIE5vPyBub3QgbWVhbnQgZm9yIHVzICovDQo+ICsgZ290byBub3RpZnlfb2s7IC8qIE5vPyBu
b3QgbWVhbnQgZm9yIHVzICovDQo+IA0KPiAvKiBVbnJlZ2lzdGVyIHRha2VzIG9uZSByZWYgYXdh
eSAqLw0KPiBzcGlfdW5yZWdpc3Rlcl9kZXZpY2Uoc3BpKTsNCj4gDQo+IC8qIEFuZCBwdXQgdGhl
IHJlZmVyZW5jZSBvZiB0aGUgZmluZCAqLw0KPiBwdXRfZGV2aWNlKCZzcGktPmRldik7DQo+ICtu
b3RpZnlfb2s6DQo+ICsgaWYgKElTX0VOQUJMRUQoQ09ORklHX1NQSV9EWU5BTUlDKSkNCj4gKyBt
dXRleF91bmxvY2soJmN0bHItPmFkZF9sb2NrKTsNCj4gKyBwdXRfZGV2aWNlKCZjdGxyLT5kZXYp
Ow0KPiBicmVhazsNCj4gfQ0KPiANCj4gLS0gDQo+IDIuMjUuMQ0KPiANCg0K
