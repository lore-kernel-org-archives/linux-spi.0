Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578101;
	b=lq5n+Zr7TCK05sE1SOFXPwMyWpv/sSC+1MJJ2S4Pvwf0rpvRES3srom0TgUam8Cu+JDr
	 zu3mYrOHU5YxEuzKbXknOJ87MBgjmaQ3BY6gK6ToQe10vx1Miq7nzwyHmHu0A9UQn0XDM
	 HhQiFVkE0boh4yIF7/vxlo346b9pvQ1sr59lkhbDLyKUoLsh1ymRdvAcVJ2OGmt9syv1B
	 9Gpcp1aTsh1wq7HrZKFHGgm4HAhFAh+56sj2oJbBImPbYTJrA6DBui55WXWIq+lfVZuyt
	 HHm7EpGfiRMKfahuFPo/vNLcaEUK29cEBjTRD1YYgffMTMFtBZ1ZygTw0UkoqFU66UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z2xAYPuWsYTfxSmxY57y8WDIdXaQhGWHwRWnjVdNw84=;
	b=pb38QHurLrXNSWmSr5Do+ynbAeP9wkWVG6NzGDGZqzewUwtydoZCOCTNFQ3sNVGTupvR
	 fehINR24IdUZuUYExBgaAag6FIk8DyOwBVN3rzFNhErbdp/HkLK/01qQq3les64BaJuCF
	 ItZ/pCIiRPzQrv0UqeWHu3Ri7cazC9H0l+N0Mzgpl8LiET/sxN9ljIMMN3UPH4kTrsHrD
	 ZflrM09WrzZ4uW3JbRwcYuLKA8EWGI4Odv795dV6aFFSMkjjsX2t9HoddUr4bRj7WIPG4
	 n5X4s9EINTXwcVb6ToqA3jR8xHCXYO7Fk4AIBOCzr4zyKcK9/utrFuRPK197Pz6Nypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="o5Vj/UKL";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=USjYGcFX;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0AF606A32D;
	Fri, 18 Dec 2026 07:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=o5Vj/UKL;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=USjYGcFX
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dYMi3308857;
	Thu, 17 Dec 2026 23:14:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=z2xAYPuW
	sYTfxSmxY57y8WDIdXaQhGWHwRWnjVdNw84=; b=o5Vj/UKLU/vdxu3uOnSVMd0G
	DcGoax7cvnpuIY2GKNYlaMAdfh8xFdIRrYNhN7T3Zr9U7NOOyzP65JbPJQLfj6uk
	dV3JV3uoYwk/MxkU7foO+FDl/TpFFz1Lc4RqOKN8DqrRuyV1JQKcoUAmA1O8byvG
	G5D16GYaYrOfqYkgR6RlPdWqCp/9+bpxQYXX4DEMTbdb2EJHwaaOSqo1M/4PUT0j
	4tfVseFaBzOP5G0crny8CWMQ4daQaRFS0R7J9ct8cVLnPHVLJMKrLXzDNCFdM4wS
	2jKjPuwhmsRIBVAM1iM+bJDSE6zsgNSAS+uCpHRdnoEAWThHwILWbrhUn3TXpA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jmp2mb0v1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797578094; bh=9fXnUeo9uFOq75KoZlypzNMhsszwlM4XRWL1coVPlzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=USjYGcFXTelGL5JN1UHnMV93qqUFmi1lMK3oMBwY3mUYk249Oqy2GFgA5bT3RzphR
	 2TiHeP+wpEDY3LVNHTvzmvvBesqU9Ud0dO3ApiyOchvoziCrAdpEyYVZGFU3Ha/rOQ
	 N60EDire0SGoC8Ahq7duR+4aFhps8Jp6nLlWONVcrBEWASTDlvd9vrxOVJF1cvOXBV
	 kYoWJ82tzOVMYLw6fF6jM4zP0K4QZPLtAxi/JdkrYuJk+/JrqLs4x/P/Jc/6RLjja6
	 g3Prd+C7Ond6piK1v4kCo2k2CkijYix28VcgursCNaI8e+HopTDloO/1kJ+uvaxptL
	 qGQdMr1K7pUIw==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 2C6F04028D;
	Fri, 18 Dec 2026 07:14:54 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id D8312C15B6;
	Fri, 18 Dec 2026 07:14:50 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        p.zabel@pengutronix.de, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant.Kumar@synopsys.com, Nelson.Costa@synopsys.com,
        Jose.Abreu@synopsys.com
Subject: Re: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
Date: Fri, 18 Dec 2026 12:44:01 +0530
Message-ID: <20261218071401.127541-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179685694166.65207.8072430929333538927.b4-review@b4>
References: <20261207085728.190151-1-prakriti@synopsys.com> <20261207085728.190151-3-prakriti@synopsys.com> <179685694166.65207.8072430929333538927.b4-review@b4>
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
X-Proofpoint-ORIG-GUID: Jqm7lfse-kPCk5JjYH-C_CeLLyqOQxtp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+xs99Sx/qGce
 yomCc6bbV3w0QCLq+JyriPgjCoLuLlh5Zav4Y56YCQMhOS0E8gYce1w5qBzzGClAcqFGISVX0Wr
 K9lcVYTUlw9b6ms1Jb3HYMDMQefOgqKZhsGlf5YrXZ/tzBZUIdbYDh3GmLDzHCJ2QVuoSitZebQ
 WaNFDd5qU177bnkaqi1asiIj8HeCv08IqxA9/Pe3Id2roB60yRb1Ay3h0CJUpKtDBtP/ajpOPjH
 ej/irl0HXhmIGbiVF4yriwqj7m93oSE6pdz1fK6iLH6IUVK7JIdIzlcRPgYohph1LgHnAuKSpxH
 i3Cmqk4WdPMh/Ky7Zd7GAwHW2DDXoHGyB6sBfteBKw8LwauzygOBu0wFyXEGITrt4rzcjRVo0gq
 hfB8xzrsvp6n0AjP5/vxRrxGfchPZdQNZyiyN1mTU1sKyYA+/MDtm5TOyqOd0G569xFWYySVnuO
 IthTKnX0TFZEBtQYU3g==
X-Proofpoint-GUID: Jqm7lfse-kPCk5JjYH-C_CeLLyqOQxtp
X-Authority-Analysis: v=2.4 cv=dPIzC+Zb c=1 sm=1 tr=0 ts=6b24dd6f cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=PiWMhCrZgk4rakVrzK4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX5PQntELQ/lY8
 mQE2+/Uh8dnCCwbyGUcQgZu6Eg/EykWYEZk2is5XlKUiEXY+vkBFNoV/5Y03/Ciu2OfMEn0dMX6
 JCtz6lwdGTCbUy6L8ectIm+f/2sisyk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 suspectscore=0 adultscore=0 spamscore=0 clxscore=1015
 phishscore=0 bulkscore=0 impostorscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

Hi Mark,

Thanks for the review, all three points are addressed in v4.

On Wed, Dec 09, 2026 at 10:55:41PM +0000, Mark Brown wrote:
> > +config SPI_DW_SSI_G2
> > +	tristate "Synopsys Designware SSI Gen2 controller"
> > +	depends on SPI_DESIGNWARE
>
> This is a separate driver isn't it, not part of the current DesignWare
> driver?

Yes, it is a separate driver; the Gen2 register map is not compatible
with spi-dw-core. v4 moves it out of the SPI_DESIGNWARE block, it only
depends on HAS_IOMEM and SPI_MEM.

> > +	dws->irq_xfer = false;
> > +	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> > +	dw_spi_g2_enable(dws, false);
>
> Does dw_spi_g2_enable() affect chip select?  We're doing it at the end
> of each transfer, not as part of set_cs() or after the message.

It does. The native chip select is only driven while the controller is
running a transfer, it goes active once the slave enable bit is set with
data in the FIFO, and is released when the transfer ends or the
controller is disabled. So it cannot be held from one transfer to the
next, and the set_cs() in v3 did not really control it.

v4 drops set_cs(). transfer_one() selects the target last and the
completion path releases it, and prepare_message() rejects messages
that need chip select held between transfers or after the message.
Devices that need that can use cs-gpios, which v4 supports
(SPI_CONTROLLER_GPIO_SS, a spare native line starts the transfer).

> We're ignoring tx_nbits and rx_nbits, the driver advertises support for
> them.  It's mainly intended for spi-mem but regular clients could try to
> use it it.  If they're not supported in this path return an error.

transfer_one() now returns -EOPNOTSUPP for transfers wider than one
line.

Thanks,
Prakriti
