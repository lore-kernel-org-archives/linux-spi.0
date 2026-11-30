Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006666;
	b=USvoQ1Io1isfVrG272E2B5QZqzk5nKbLKbDyM8VhXboMApBaAqu+tyyNBvoagGe7a20z
	 z2PfKqpzz5lZnAchKAxMLp/OcCEjuw5DNspobopIy62NKUo219geHOR8VtvN1hL4yo5oO
	 2PneVZMjNpNImVCle0ZawUamyyb239W4vabNFu1IMlGGDxWPWYg/dmCDtRnjkxoKyQuUz
	 PrZVqP0KMcFFpF8+GD2NFNR/EQbsGg6fn2FIcCzMlepnAnWjso6hnKU8UHtNg87xbtgzx
	 XBPt4BudrdYrbCi1/U2mdyw2JmFVg5bfBWdIvUPhRX+Wv7J3b5gsh7nvhHeOGZqBgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6mAYttZiQ692Qrf02J0QGQDOmP6NgMOmzWkOIBbXAow=;
	b=4L9wJHtGTMy77pCep8Arj4jDnKA0lwjpDK5iBwqdGjHuWpIYYBeU3gsF2DbL738OSYGg
	 Ik8sYMfrqDwtyW/2ajSeUeuB1Oom7QSxPgl//lcer3eoPHwBZZMrWfoNN7UDPOgmw21D3
	 E/QETG2p2KqZh/meZdz2VvoDSIA7+uXYGlYEdk8CRMGyHDhy7g/cABG1jn+juGwxu9TgU
	 zGdz4bPUS/MyqABBDnA91dyBt0I7Qf72UTID7fJkVjDB2CapR52+f6zXrKDlL1pRmJayS
	 l2RhVNVsqB+1z5WQJaNeBr0HaQN74v0nh81u59Tdz8AKO5E+dX9351MTUbJzbgmRQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="iG4Al0S/";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Jx7jeZtP;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BD5606A32A;
	Mon, 30 Nov 2026 02:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BD5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=iG4Al0S/;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Jx7jeZtP
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0iQXI2461057;
	Sun, 29 Nov 2026 18:44:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=6mAYttZi
	Q692Qrf02J0QGQDOmP6NgMOmzWkOIBbXAow=; b=iG4Al0S/a0YbLJsVU6AmXmBX
	TRbYJfwPHvTPW+z60CYvs6TI8Butq2LzYFkRuawKJJaY2MinNNZmZo8X+CIulnvW
	kHPQDOrF7z2S1IyhvPoWKgg73oUNrwEODsec41cJfexSZx5L8JSLGgUQtuXuNgOx
	GIx8+ZpuWaz2MSCxroBBT41I6ynDZbNz1R2qFsAfZRYeMrZCJ0JqsVI/fgwtHchp
	3UDa36mg3mpEOfl5jc1yqPATGbo9o7cm7I27UedbPgeYg+mzJ/1X77ECoyp+1U8d
	xIBTR6krfhoZE8QIx5v1USreTqn13oFbpxH23feVHUgDt343KqVt+a+HnVR1dQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4j7xfkun2p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796006625; bh=1uh1aaRGu7PijxyHmZKrH2fj+lffScn4YhpyhlQlX4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jx7jeZtPChsJUCbKPrhSUSy0IU3fVsHBLNevkKhE8KM2cU4Sl3pjQhpEXIc9otHWq
	 TqU+hzs8rJwCZ1lkBDE/kZ7TTV8V5eTs1m1YNnPSC7v87zneXdjrFGEDN1V0H4VvbW
	 TALiwvNrF1yzoIDJ7MTfGFhoIYYl5rZnJBlutEMinAkWaRqjlnVFDT+b7DIpLIYwo5
	 i5EYHcjqFruyzKGUAHJcw4aUYKlP2ViQnWlOJrNps9d7HJFotZOt0FprN9pd2hTAGR
	 PkF5ALsUZf+ISzVM82APlTN9N6kFeftnEriMCkFwa8wZyZU+ddlxl1kQMHOl8Z+kUo
	 rn1jzlPGJUyiA==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 999A0401DC;
	Mon, 30 Nov 2026 02:43:45 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 59538C05A3;
	Mon, 30 Nov 2026 02:43:41 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, linux-spi@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: Re: [PATCH 5/6] dt-bindings: spi: Document DWC SSI XIP properties
Date: Mon, 30 Nov 2026 08:13:32 +0530
Message-Id: <20261130024332.4305-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <a5f9e438-4551-458d-8df8-c8a902c01446@kernel.org>
References: <20261119100513.433044-1-prakriti@synopsys.com> <a5f9e438-4551-458d-8df8-c8a902c01446@kernel.org>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX4+CqOpIXnZzh
 hRJOsyTxi+IEVD1WfU9mArLq/GhhdVTq/9qVsUUDHsbRJsSfwsAZqliFP5LR5iYQP5t9/ZExf9z
 O6RC9ZzC2VvlQSC8PzCNU05/OmUZJfyT2G1Z6GezzZmEw0mjYv9JpIPlqo8OJoiimDQmgMtkDyw
 GH/91dfLhwl4PGsQWcoKs9lahoxvVezXAbcaFJi4d0wlPOtytoZeNcSeihcToY0zJEZaK4+rEie
 k9CJnHnL97UGn3D4oLc5r1AETTfJ4tS5k9c4cL4Y8eLSWaN3r5z+geExO34xUDzJSA5jiYzunON
 /r8JzNoLww4JbbdJVGKfbPri7MufwG0by0mAYws5ian+aPKjQw/iTG+MQnIs2LJz6nkm2AisFn4
 tqIwpAv1cqqE/KAWNGbCN3Lsx0/ovVCn7QJJCd1TDmacaN/3cW5WNKqvjxhRGedLNW4ZJcKoSNw
 ohgdoOXQXvOaotvYXGg==
X-Proofpoint-GUID: S9bIvzVYIJ_yBg-oEHAXIMrmsxYt_yAc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX6op7botpkvXe
 CAdVQq9VItN4gWG39yllPnixjhzycuJztUPfAFy4yN0n4+U3GTZqCzUD3h+cNX5rDKwAHnrz1QK
 WLHG0SaZZ+4hwpImasl4lmJasZUU+wQ=
X-Proofpoint-ORIG-GUID: S9bIvzVYIJ_yBg-oEHAXIMrmsxYt_yAc
X-Authority-Analysis: v=2.4 cv=GtvXaU1C c=1 sm=1 tr=0 ts=6b0ce2f1 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=zJRp6_cAMcgA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=0a3_5SI-6W3mERGP0yYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1011 spamscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2611300010

Hi Krzysztof,

Thanks for the review.

> subject prefixes matching the subsystem

v2 patch 1/5 uses:
  spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller binding

per Documentation/devicetree/bindings/submitting-patches.rst.

> complete bindings

Agreed, splitting the binding across patches in v1 was awkward. v2 patch
1/5 adds one complete snps,dwc-ssi-2.02a.yaml rather than an incremental delta.

Thanks,
Prakriti
