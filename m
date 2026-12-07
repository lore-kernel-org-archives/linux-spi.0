Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633708;
	b=2uSbqBcNnWeHh1dl8OBBgncaP1KlBK7g4RSFeuXUkAYlCAFG7CQ89FpmRRqp5vzWfDzp
	 tbtGHerWOF+EKoHv70f5y7bicsrQnboo8iI5Xty2eAveZgbHypUBkL2UukXY4MIOYZ2FI
	 OT1qmLfgD7U7qXW3/hV1qgcimZSHI1PH8IGOsaRgYklXHmxNWX51eYLZfbO4CeMPQVejY
	 joJmduJt+rcbV3GXxiYEsvG4pkCuYbqZh15CpbJgNsU8nyLVAQEtuiR1YEovRqJetPhLV
	 qoqSPXhH91k3SeoyrXIWeDffPM+NzJG1CijJ5BvQ041pFGahmygJ9jhODHHBencmGbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJI4jwk7IAfVLYjO6jdFrDkFHnoBZ4o5H0iVw8h5ckM=;
	b=QxVI+Nf/6f5fpyPdwiqVuTElk6bQGU2p5TMqH6SW/ZkbbD1fc16L1T2KSDOL/WXMQxq2
	 0tngDk9MjAZHU9w7WhxmVGIxKE7rsEodW/S9uviK5oHQcZ69eO5bA8PJ9u+CRN5HhsxZr
	 0koQ0yRQFhHylBuSrcACdlpBAt52ee6lpIiUdGJewpUmorD9gv8x7OCn+0Qq1T1UcdxNj
	 1CHWzFeIo6tDU0j2oYZ0WJRLJOpuEBf3TdqTnFtWaICX40GWV6wxyyxPuD44gEGR7IS0N
	 ib454reSCayzKtG6kBtOpNSuhYnjZb/bTMPs4S0GHDx0MSM0Jv3Lg2xadw+GAL3Jc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=AsmH6zfF;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=OJ2LwV2f;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7113B606A326;
	Mon,  7 Dec 2026 08:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7113B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=AsmH6zfF;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=OJ2LwV2f
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76iJ3W1673224;
	Mon, 7 Dec 2026 00:54:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=IJI4jwk7
	IAfVLYjO6jdFrDkFHnoBZ4o5H0iVw8h5ckM=; b=AsmH6zfFyzEyCEy/WpyKtTr2
	YFD947fXIrwfpeCzZl+UH5b7yce/RcxAlUd9Z3nyafxWC/YpyxTp1x/d+taRia4Q
	xHnUzJB6OTBPud7BdLFI6ruz6OoNjnlMYsgi/NnBKXNb2WQfrODre6S6W1k7lsnK
	zFJ+oSut/wz0nsr9j3tiE077jRD90EkqSVkJ9fE0sNh5WpY6n4/7Ix2BnTabudxF
	fRNc0UZNKZo4FBtkNu+J42SN+ACOvlrUsF8N6T31KIK9m0Q/w4uiYJIDA3dUu7CK
	dEvTGgrNm3tS83j5lB0+txA8j/z4UgzPzgqSAiC+BbqNL6mQs5xltqcN9uVdUQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jcjr9qsuw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796633689; bh=nv5ICnvIA6AOMuQDLxjRaTnWtsO52cESXGG8KDOqc+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OJ2LwV2fCbtBv5yn8xL9c/dMQddDA7cT/Jjf1+HztA3UnG9dk9fHjiZS/NRItUDP+
	 DUrWoqZAjgEm0L/BL5u8QQavJv1voktSndbtHjgXGRraVMBVmUYSeBNX19z2PMgSax
	 w5y4vHcm5RZNY9VwrhXv3NQrFiFwiv8cpaMsfVnYvCvNzYfajrlIlWWYWtjib6P4pJ
	 MuMl6Ek+M5Ck7KcIjRXlUoEZBElBXfaZ270qCzzH6F/SJFAhfByT5VNTUYnW1JX06n
	 xYkm/I/5ogpyx9TgX0JRKuzLTpC/mWNdxk5Cmw+0Bfw4Nuac505G/fGWTr5n+7jHe3
	 sZl4UDosCi9Sg==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id B0BE44015C;
	Mon,  7 Dec 2026 08:54:48 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 133D1C0169;
	Mon,  7 Dec 2026 08:54:43 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: robh@kernel.org
Cc: broonie@kernel.org, linux-spi@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
        Siddhant.Kumar@synopsys.com, Nelson.Costa@synopsys.com,
        Jose.Abreu@synopsys.com,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller binding
Date: Mon,  7 Dec 2026 14:24:32 +0530
Message-Id: <20261207085432.190061-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130164106.GA872464-robh@kernel.org>
References: <cover.1795683279.git.prakriti@synopsys.com> <ba68924289d632fd49c4e1a42459e3a426edfd2b.1795683279.git.prakriti@synopsys.com> <20261130164106.GA872464-robh@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=QbHzLcbv c=1 sm=1 tr=0 ts=6b167459 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22 a=_5PH19BeZJYteW030sUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX51Ypny1jatk0
 Bycd+C0dyZWtFUtxGMnWsmBpiPGcVWuYNhHYAS6PBNiRwWkeAZsTuWpQTcgr3twAPavJ+q/197S
 c6TXCCiKx6qqvr+dexSfimMXzhI63/U=
X-Proofpoint-ORIG-GUID: uRazhyHT0YTSt0FnV-oybXRAGQPbGkoJ
X-Proofpoint-GUID: uRazhyHT0YTSt0FnV-oybXRAGQPbGkoJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXz0NFbXn9mbtv
 QKzw1llp9adRr/sfKCiozbYF1LSXX/HVpFOofCEVynYtPcXuwKXzogPRwdstJz3mwGTyIEOnHkZ
 DpFVd4P1BQvLFfPFBF9qBwcoRfuwjFofDeyLs5Y4MUAqo0KLkpmMKQyAa5+p2SvrrKwH/gtRnaA
 rh1qcnXejTwc/sP/LWxg1S9+uL32qbSr0YVNjAdI+7zv0DlN+2qs2IVXqbCYaV1cdF//EA0zL9a
 1XLnLWIimaik5LJenbUJjqoxUrOD7vfKdVMblobfmH4ISl0Lk10xZldPfTrR7v5L996OD48XX/z
 WRftHcqQQegfFIvRoMtAO8gGDPQ96HbMx9RUg3w+gOgxwRNUJrMrowNq7ynWMXXNaK5UxPiWcw2
 u+c9ydtsPjseNM71TTnmzn0HuoknBqFqcvucqyhBfvj7n5E6zXblzZKxRNldPayK3It0Wjo4/d7
 6a1wHjJ9SuIzkW0Q+wQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 clxscore=1015
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070025

Hi Rob,

Thanks for the review. All points are addressed in v3.

On Mon, Nov 30, 2026 at 10:41:06AM -0600, Rob Herring wrote:
> > +description: |
>
> No need for '|' here.

Dropped here and on the other descriptions.

> > +  compatible:
> > +    const: snps,dwc-ssi-2.02a
>
> Is that the only version of the IP?
>
> We generally don't allow only a IP compatible because there are
> typically SoC specific quirks. If there's no SoC (or some FPGA
> validation platform?) yet, you can do something like:
>
> compatible:
>   items:
>     - not: {}
>     - const: snps,dwc-ssi-2.02a

v2.02a is the only version this driver supports. The series was
validated on an SoC that is not upstream yet, and its compatible will
come from the SoC.

v3 uses your form. With only "not: {}", though, no example can pass
dt_binding_check, so I added a Synopsys validation entry for the
example:

  compatible:
    oneOf:
      - items:
          - not: {}
            description: SoC-specific compatible
          - const: snps,dwc-ssi-2.02a
      - items:
          - const: snps,fpga-dwc-ssi-2.02a
          - const: snps,dwc-ssi-2.02a

> I would assume it's either 1 combined or all 4 interrupts, so define the
> order.

Yes. interrupt-names is now the fixed list rxf, txe, txaf, wsf, and
the schema requires four interrupts when interrupt-names is present.
Otherwise a single combined interrupt is used.

> > +  rx-sample-delay-ns:
> Drop. If this is needed, then it goes in the child nodes.

Dropped from the controller node. The example sets it on the flash
child node instead.

> > +  snps,xip-enabled:
> This should be dropped. OS policy as sashiko points out. And you can
> determine XIP capable by presence of the 2nd reg entry.

Dropped. The driver uses XIP when the xip_mem reg entry is present.

> > +  snps,xip-continuous-mode:
> That's a property of the flash, not the controller.
>
> > +  snps,xip-prefetch-mode:
> Why would you not want this always?

Both are dropped from the binding. They default to off and can be
turned on through sysfs, since continuous mode depends on the flash
and prefetch on the workload.

> > +patternProperties:
> This is not how this schema is used. Drop.
>
> > +      rx-sample-delay-ns:
> This property is already supported in spi-peripheral-props.yaml, so no
> need to define it again here.

Both dropped.

The yamllint warning from bot was in the dependencies block,
which went away with the snps,xip-* properties.

Thanks,
Prakriti
