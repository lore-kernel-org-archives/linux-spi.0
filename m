Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578018;
	b=CT5wOpoLldAlMgWnwsOeRPxWVXQU3ouby0SdzRsfx4ym+UH3YGcMv5fadgV+BsgaCzLa
	 yyMSTalP6rFU//rgNO+eNLvlK4odIwugiZsisOuWxmC8SYoCngac3q1O2OXbfN7m5ZYld
	 vGoz3YPngmm5R4P+sC6qkJ80rTctwFYl4s4yjiT38p+BBpsFFZbg4stO45BJS5rhQEeQp
	 wamDuF7O9YBqKOcFAZGMR8rwVkd9mBlOjDb/si6VS9+ArDWP2OADUkirDvnUPLuZA6CSS
	 3l3pthFJPIu7GHGdi1VTy/eHeFITevO5gEK41r3w6oow16Ynlx/uSNty8CJDixlR7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B3ELfufy2GJz0l2udp2aN9w7ViHSRWYNw+gALt54A9A=;
	b=EKbiOUQG+njmXYYO1ntfWJO4wzrpOX3FfYXqxo7UM5XaNTvlBWQD5/nZcRsJFFbr3g4X
	 sHBba3CUopGRmoxOwXbHMP8YN3X7MI85U9keWlqFsvDL52iGpZvjJ8EdTq8KllQ/yvjJz
	 Gbnls/o4Vw6amjA4lailxWht4hNRQ3DsGT1bV9aaWDlw+PtZWJD879jAuMYsCijnVugHl
	 SGCN0b/I7MQQ5I42nbD267+iNwER0deq/8MXw+BPVaG+SHNq0UxeE5yOuNrjkrfwfetRV
	 fxu49cdmtZF3qyGce2IldPNUDHvvlbbFv2PoKywKQBKR858AOBefByH/t9eDkO1IiEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=N8iXvYLu;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="epgLRF7/";
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D094606A32D;
	Fri, 18 Dec 2026 07:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D094606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=N8iXvYLu;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=epgLRF7/
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dNj03404431;
	Thu, 17 Dec 2026 23:13:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=B3ELfufy
	2GJz0l2udp2aN9w7ViHSRWYNw+gALt54A9A=; b=N8iXvYLu3uTOgyZVLpJiglKI
	8XnBuRQLEzT9cVU17ukMcPaVt0mgyG3S9CTs1TSSCBUzPfXf2a0iZl0IBLD7n8Kt
	r8JdWvMLtQCIlME05RMvxfJEEjCHEXrjBUltGkPqK/ccZCbC3JIyxsrH1pRxAPd0
	m1MXjRW+1Iz4CMh0R/4GB2LDWClJ7nhYFIZhGpZWxU4bygKloGRbR3Qd5cs9G6w2
	3EXBmxu+h7gFIms4IX7oci+Y9M7dYGK9kEGKbZroepK/oB0iIJorNXVuk1a1ngcU
	WZBhg+UnNtvC+PRtgiOvXVSFaRVxMC5emYCt1+OGFM1Pj2g8cv6O4EP7qeVL3Q==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsjqst06-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797578011; bh=GSnqCJbq0av5QmjhC/TPLXo1i4Q5qJTev1Cy2RxYxTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=epgLRF7/u5pKEzwj0GBk2AIT3LiMolqgC0FNHSuotjpYRXsAzgH5NbnLmyvNgqEIM
	 juE/dh0oEsj1U2vQzZp5JLSMFkbSdgJHlmz7MxB2VutO2ZhfcjT9pZSyscCWNXxbmK
	 WXKvr7yU75HSeU80jcHSf3kHULCDvCwIQ+9cpukNv59ZCOMNkTlki3ZdyHBvJIkjPz
	 gW85mei7zzTPqNxj2nP/1stcOEYswO7PcwR2BCG8snN0W1yVRNho6DsBW4Zo/5NJQR
	 aUTzqaAAd2x3nG0A60D6yGNu/vfbO5tLkCXnPN9x+Hwj+pDhfB6hFxrUyvgigv1KvV
	 beCSURf9ymvbA==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 9052B401B0;
	Fri, 18 Dec 2026 07:13:31 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 197B5C0A61;
	Fri, 18 Dec 2026 07:13:27 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Conor Dooley <conor@kernel.org>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant.Kumar@synopsys.com, Nelson.Costa@synopsys.com,
        Jose.Abreu@synopsys.com
Subject: Re: [PATCH v3 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
Date: Fri, 18 Dec 2026 12:43:22 +0530
Message-ID: <20261218071322.127522-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-unsealed-quiet-a168a1b1e045@spud>
References: <20261207085728.190151-2-prakriti@synopsys.com> <20261207-unsealed-quiet-a168a1b1e045@spud>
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
X-Proofpoint-ORIG-GUID: Kt-XTigfGw3qRKteiNPltLar7JpKfi2E
X-Proofpoint-GUID: Kt-XTigfGw3qRKteiNPltLar7JpKfi2E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX28ktYD/MMySA
 prJ0E502OTErVK+TKXeMstjmoxiYaZKc/Us7f5kLqMY16S4m6+MWv+iiQqI7zzv7o4/yOrasaKa
 htSyjGRJAPiH10u0UmkwttVn/1iAYeU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXx3jMoHk1l6xn
 WW2bcMUafLzHNbnK4FErToSIUVDmJKsxxH6H5ZM3Bt3XwPE+Epa0wk630EXpVshMG9kwZ/6cXBW
 DtkQq+wwZerXU/No3OfnFvAwrKPkBZE59rZe0yDedIQz8t4SrPf8UmT6IkZo/taKKFaXJDAMUgZ
 14XaDDifFcm+WVT3KxyowK5u7mIs/WDV/XtxBOpDQjSKAR7vN8JBH6IjToIoHWb3Y3yySXecnZO
 nV4xQBIWo6HqThGhWuahNkeOeYSfuFmGVvNMNsEUEIJrtNZgIvJp8wUsXGiRZhP7AGHSFQMyFCQ
 Jt5cd68GVbacXUq/n3n237gSFmfS3BWSrvC09OZG41D8W21tjGqiRDYwo3nMjj5Gnd+iYxHuwVT
 5cFKfEVwjwYDPj2h/tJh26/+QkitvleYLQI9mJxY2aSHcmGwVXoO/f+U+jQEHzd8WNDrjbN95Xq
 fYQKwFmixCd+fMvWtuA==
X-Authority-Analysis: v=2.4 cv=XIOl2ghE c=1 sm=1 tr=0 ts=6b24dd1c cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22 a=Z48Kn1F1ZOjw3--FhfMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1011 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

Hi Conor,

Thanks for the review. All points are addressed in v4:

- compatible is now the plain items list (fpga string, then
  snps,dwc-ssi-2.02a).
- Clocks are "ssi" and "bus", both required. I used "bus" rather than
  "apb" because the register interface can be built as APB or AHB.
- interrupt-names follows your suggestion: "combined" alone, or
  rxf/txe/txaf/wsf.
- reg-names, clock-names and interrupt-names are required, dma-names is
  required when dmas is present, and num-cs has a default. num-cs is
  now described as the number of native chip select lines, since v4
  also supports cs-gpios.
- The example no longer has a flash child, and the MAINTAINERS list
  entry is dropped.

Thanks,
Prakriti
