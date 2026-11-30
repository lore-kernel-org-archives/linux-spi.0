Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006520;
	b=A/6mTUKh2SR5AsG47hK0Zs3/C9xRnh+gyCScJW3bufBKiXoRVBstJwVefUkpXbP+EKk/
	 ZsEIC5pgDhgLpbKU4AqCxh/IUtFnnTSZLEeSx2vKPjtzlEF4D7D9KglNadNtsUkgkphnL
	 WO4VNR+PmCwoA9u7CU4Fq3YlU9ET1GjtswP7+YLFcuqlthq1YhEvJsOzyc6k3FSMsOdD9
	 KA82CrkpxRhOCnVq9D3iefdu4ZMiMmTpZks9kx/TICqHNYBDRkKRAAA/yRnskoa2YnfBc
	 4E0MNGo9WEIMo4lanhj5MgMFroL+fvOaVjnsTA8BHLgVJMhOZEXxMVyceTrtDA/yt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mtkvFmluClLBIHLTlkpBYN4cVLS3C8SM4LCpD/gdPKY=;
	b=Fenl8Yj4TMK4mJpPuxKxLMUYzGpyfACu2GJzsF3oCwkfS/lYJfMftkUXrjj2IF5YTgLk
	 LMjJDfVCvjrINAXoJSrojEBwyJUTnU3amxKtFG/IDu0zAcHFBPo2uEukaxf/ng3BHPJaV
	 3KnF9SlV1F/GIE3VAZygXvlGr5Fo/VY1kSVYHJHk4grbvshrnCHg7ePz79joPDiVWm7Gv
	 p1A0yIjEu535IPh926SD7SAkqghnpqOqSoz5rkLUNaIggzOvnXzwnliF5OM/pMzYdgxng
	 EeWWEg26JTWPJLPa4dlKrcclkGgzxYmMqQB4Mb7Ahf/B4evukjBQOnOW/iiGWiF9E8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=LXJh68WD;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=kAceE3sJ;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19718606A33A;
	Mon, 30 Nov 2026 02:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19718606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=LXJh68WD;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=kAceE3sJ
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0iWo02461170;
	Sun, 29 Nov 2026 18:41:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=mtkvFmlu
	ClLBIHLTlkpBYN4cVLS3C8SM4LCpD/gdPKY=; b=LXJh68WDgxM59lV9v1OA/ONl
	DB2ccAhxUpfnycBEv5oU4YkfzzlBGkYHM/67VvTRhy7Ut2mD8SpA3z3MAQbyY29i
	/0MlKjFIfdpv0RQReI/bvQ47lHFyKzmldVyejhoIMt6xHyR7EfA/hp0EN9IgEHDX
	mwPKWr3xSZre1KRjNj3zmnO3CVGQn+fi/2IFmXoyWS+5CtimW1PlOGTtEHyuvd8J
	86aEB4gwe3AIYHHVtMFv3u3ceG1yK6AoH6suDpzU5/iARmlhNVvQV/SVIXKKfYIM
	NBro2pIelB6scB4CnTKqxekPnui0TfCqFoJ18AvZxCLLs4VA3elhv4buALg0OQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4j7xfkum03-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796006508; bh=mtkvFmluClLBIHLTlkpBYN4cVLS3C8SM4LCpD/gdPKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kAceE3sJZhl073I7VpSnh+3+QWtRS1beXmc3zbTWxCUpVKRaedBYfPOUMS9U2rwa2
	 UR5OSAfY4OFtTMYmnttpbFnIHU9XK5M9OcAHt5ju9cYDgGcU4Vfmj4IgurthcKntWc
	 KOifdnsdRElntO+R4MJ8O6ZAPvmEoDlkQoO3e1wwHEOI1/jZI0paKRZOCzI9r3yWRp
	 X2EM+GGMjF9joE3pglE+FZutdhTETPmNuY3MWptjLT6NMJP/Q43H8biPOUUylCfj8D
	 IA4nxuZmiUWo7MykdrQ/TuT1AWlusi7tCQ0g5B4stNjpJTDBW1Mk1zkmT+2f+y6qHF
	 xEku4siW1R3wA==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 9CAD540408;
	Mon, 30 Nov 2026 02:41:48 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 55570C05A3;
	Mon, 30 Nov 2026 02:41:44 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: Re: [PATCH 2/6] spi: dw-g2: Add Synopsys DWC SSI v2.02a driver
Date: Mon, 30 Nov 2026 08:11:31 +0530
Message-Id: <20261130024131.4228-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179511909433.116416.9010484552833951379.b4-review@b4>
References: <20261119100513.433044-1-prakriti@synopsys.com> <20261119100513.433044-3-prakriti@synopsys.com> <179511909433.116416.9010484552833951379.b4-review@b4>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX8tkhrxGClOT/
 X0MNzQUvBy1D9KtxPsEtNFjAB5BOHGEwArS3zRESjOvZBusgERQt20SQkWjdaZTSoeIjYA1mziF
 clo96Q11urpxkIA6SsaRgG25NrHJ0fXYEdLNF0DZ9FdbhuSRwFL0qI1Cusyzj23BgLv2UjqckGa
 M2CYRumBuoId79IMYz1GT1LvKIXpo2GYgjRYiRt/vLst5TdYCjwyl4TdZ0h1yhcYY355NJxTsx4
 Xd819eWTPS3y+hORzbBRqJ86qg3/TbKI4QeNs9t/E43B046i8adH1LffbX8hFytqvclknVvvFT7
 Cwb66CsoktPPnVIJCiK6W1A2h2fhvTuTn24yj7x1Zhwmz1SFEkpgs9R4q1gNMjM5GDVlM3V4HAF
 NkRvqUYnWCQfVDOVBHtQIKIps3ErlnTJ9M7fs4Vy1xwPt8CWEa/tkcsakfeNKvzw5EHcVsldmft
 g1VtoETpbTuAKAs2/Mw==
X-Proofpoint-GUID: ibAwA_PSe1_K_Uky8n1hvW-1ayWXaQgw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfXy4wQv+VSjdzw
 q9eAdRJWJS72FUdy+Qroh1MFj5OtzhwXSokXXHEn5pRjSPjwbM5CIStSVSKWcptf1ajPE81BCB2
 wDKIO9wE7h+Fo2IKCdfsumaE9H2GT8w=
X-Proofpoint-ORIG-GUID: ibAwA_PSe1_K_Uky8n1hvW-1ayWXaQgw
X-Authority-Analysis: v=2.4 cv=GtvXaU1C c=1 sm=1 tr=0 ts=6b0ce26e cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=zJRp6_cAMcgA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=2juUsw1pjTksBKidpG8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2611300010

Hi Mark,

Thanks for the review on the base driver. v2 addresses these points;
notes inline below.

> F: drivers/spi/spi-dw-g2-*.[ch]
> There's drivers/spi/spi-dw-g2.h too.

MAINTAINERS now uses F: drivers/spi/spi-dw-g2*.

> drop debugfs / consider regmap

Dropped debugfs entirely (no register dump / regset). XIP runtime knobs
(continuous, prefetch, mode) are sysfs-only.

> dev_warn_once()

Done for speed clamping in dw_spi_g2_setup().

> timeouts should be scaled by transfer length / bus speed

FIFO loops use one deadline per transfer from dw_spi_g2_xfer_timeout_us()
(BAUDR for the active CS plus slack), not a per-byte 1s reset.

> half duplex vs transfer_one()

Regular SPI uses IRQ-driven full-duplex transfer_one() (TMOD=TR). spi-mem
paths still poll the FIFO with IMR masked so CS timing stays atomic on
exec_op().

> open coding spi_mem_exec_op()

Same constraint as spi-dw-core: native CS drops when the TX FIFO empties, so
we cannot use the generic split-transfer fallback. Each op is one FIFO
stream with SER set after prefill; the rationale is in the driver.

> drop dev_info() in init

Removed from core init and probe paths.

> transfer_one / local_irq_disable

transfer_one() and set_cs() are registered. No local_irq_disable() on the
transfer path.

> only clear interrupts you handled

The IRQ handler acknowledges only the FIFO error bits it handles via
selective ICR writes.

> mandatory IRQ / named lines

The binding requires interrupts. Probe requests rxf/txe/txaf/wsf by name
when present, else interrupt index 0. dw_spi_g2_irq() services TXEI/RXFI
for transfer_one and FIFO errors.

> validate num-cs

Validated to 1..4 when the property is present.

> devm vs remove() ordering

Probe uses devm throughout (devm_spi_alloc_host, devm reset,
devm_spi_register_controller); remove() is gone. CS for non-mem SPI goes
through set_cs() at message scope.

Thanks,
Prakriti
