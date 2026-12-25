Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174928;
	b=xz3MEQ+DBiPMJqCRKqy+aNYd511Vo4yaUU2Z/PI3gihqlh+7GcwPqi0HNfRBN73jdKn1
	 ipYMR3/RUiHCNhWZKtqaFrMAwnzmU+3JROFHYobTqmtlpJEv4vXFCmGxUneiJ3UkAAmPM
	 Xl3NZegWmFbDB/dUfTi+IN1b52tJRdA9DoNQSpObnp3baOa8BABw7Jo8/ZwOZ0yzXQRpY
	 N+SeMDXqaswTMtf6bpOQmcgd0gWjd5T/hkHNMFeVHrQUkegi7KdrvMr06ov5xDRsYnk9c
	 fzntorDaAbafKWc9fdsIB7VZINkXpDV/BtZ9X/b9BKzNCHI+pdstR+FvSG+Q2VcGVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zzt6zdBlQAqGHqrLm0gQzbInKhyurlS5msiJUHD1VjY=;
	b=bZGUs9uRtLdpmXlEPWP9MqgKrpixHybawdaZIcZKDM568xTIRJ7Rl1s6NbTzRvoMSH6a
	 0yeb5r/YOVcWT2CLe2uRiDBFCbTgrBoZ7v+G9CfM3YAQitAj7ZUi9agZ/AAwT6TbJR6m9
	 5uvIc9yRROQbjQ+BcAq5AeOA7taRPK7NBfibVLCZwn4xOSfcA0dgFubiwa6KZFExICGeQ
	 IJCSgLGCazhvQPZrmrj5Nyi5Hnjp4KzTto5wxUfFVGRK/ihoRoQ/ciVLrrwvCrIHJqcsm
	 EiFmRIYyRTab0vT0DdDzy7yvhcrCXDnyUd8uX6UxcFzfA7bGyaqrLoZAVanNjfvZLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=jYqQmxtH;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="jqDT3O/w";
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0725606A31A;
	Fri, 25 Dec 2026 05:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0725606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=jYqQmxtH;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=jqDT3O/w
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40Idc1540793;
	Thu, 24 Dec 2026 21:02:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=Zzt6zdBl
	QAqGHqrLm0gQzbInKhyurlS5msiJUHD1VjY=; b=jYqQmxtHpgcWErESPQdEFt0R
	/RxuMGVeVFHErxQqgF+h81AtqygErKK8tsHQosW0yzrVpqOUn4UukGik24VpqpnG
	GchNDWxWfx6olugslbUhM//KzpMB2/x/4AJNxmLNfpTz9+lpvVMcspy/cU//hCFK
	aWMe7nc8ggJbz3r5VXQzSCBlvXkngrnsk1M7jOOoMgjy+rsV5kKzWy9YXzt/IQN0
	k5r6Iq8q5KbXXWAmyHSefEKkka81GF2ijxvy/bnilgTnkb6wawuw24PBMX66i/S/
	tta7NdiCGv8qaXZnCTJyo5uggYdFS2VQFcQ6rxO1Znu5HVgTrZ7IZpnu419NCg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jrxcvcsjp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 21:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174920; bh=Zzt6zdBlQAqGHqrLm0gQzbInKhyurlS5msiJUHD1VjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jqDT3O/wTYY4Mkdf4ufqaheQeMRW/T5kBw+ec4ik9yfLFvM2ZWG/maF85Evi5dEnd
	 4Sa6BDZHq8GqLCdLd2tdTmPSE2Q6b54DOTIXf6HNgbzQjoZyuHnFsl3tiWysNva8Pz
	 nWN/0E7Me9j2+rnrPQrWEp/DhdSCOamWk5wejPscqnZKK3pFbgEcioxNhZxSX3aRyv
	 Cq7gERMEpjIY4b2WMq0STbvjpERcTOYW3tfv5Hf5OWs099/c8Sxlts4tMEH3DA2k/d
	 JFwLmtQRSihRojubG5AImuCWSvXknSwCj7cNlqYGkYg1LCsRSN0cQxOwUhmd/+cX7u
	 gcXG8Ez3b7GLA==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 018BD401B0;
	Fri, 25 Dec 2026 05:02:00 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 997EAC014F;
	Fri, 25 Dec 2026 05:01:56 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Conor Dooley <conor@kernel.org>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant.Kumar@synopsys.com, Nelson.Costa@synopsys.com,
        Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
Date: Fri, 25 Dec 2026 10:31:50 +0530
Message-ID: <20261225050150.410309-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-depletion-washday-5a692746ed16@spud>
References: <20261218071053.127477-2-prakriti@synopsys.com> <20261218-depletion-washday-5a692746ed16@spud>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX0OBiclcR47uX
 3HVJ41w84RfPgTKJu2KEMhM9HRZZCI+hNrsSYiNYAq9I8+uR/VWTs/pSekbvjJFJ4PlyYSjfEZn
 yon56XWqphYgDgz+eR0c7qdI2skxHLs=
X-Proofpoint-ORIG-GUID: 9gDjaRMlWAfmIgAFwLIvIFcsy4-XBU4h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX05MILi3BaL+z
 y5z5YkSWpNbCoB6oalrOo7SanjVKCrwSqQOnA66qR/gCvE/GQqlrv0Ws7RgY/Zn+AemTZt7RoxG
 lIJH1KetrBsfy7e1XRGpFp6ideLXBuHI+NnW0jUHtukzGZoxqVNYBH6VsK0RvIqoaZGbiPY6V9j
 /8+AIzD5ZL+8KWEbE3UT5khx/Pi9EJZLh3WAVzbHrkU0R0oOKnjdBqRSP+nuOAsR3i2bm9NHlIu
 dPHXItgXWTwNh148d0w+5PJJ+Gxhm96o2EdVkyanLflDgYa5hDdi0JLcDx3PL3sjAozvJhv+tq6
 2MfBFSSjUyEiwgs8x/70EDIgo4PwTnzhOLRJlEeuHkFHbwDxPVXHi9wmt4W8UEI65eMx8WEFvEV
 7ZwAQAPGkb2rLYc9haVBhpeDA2b9tI/x36GveHlKYY+FPPQem2K7yfA7QM/Yxb3vNQUYuMcA82H
 n7iKgwv09smpDfDekjA==
X-Authority-Analysis: v=2.4 cv=RPAmjIi+ c=1 sm=1 tr=0 ts=6b2df8c8 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22 a=IbZa670wmx3IdQbMcIgA:9
X-Proofpoint-GUID: 9gDjaRMlWAfmIgAFwLIvIFcsy4-XBU4h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 phishscore=0 priorityscore=1501
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 spamscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

On Fri, Dec 18, 2026 at 06:47:43PM +0000, Conor Dooley wrote:
> Signoffs here are inverted, Siddhant should be first as the attributed
> author.

Thanks, fixed in v5: Siddhant's Signed-off-by is now first, and I have
added your Acked-by.

Regards,
Prakriti
