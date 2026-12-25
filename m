Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174966;
	b=yDHxhctLKw2v77VrLeIO2nyzG0H+ge6wIqHkg4CZlTZGJXVO3TCPBIfTzEhtLve9ii0N
	 UxiCEf68faFzIjw/bvEZ1AYEu1L5qWn5KC8UU0iAW2geVITE8XwsS04QfrBKJt4wgQxvA
	 e70eqHqXvOnHTYNJXTi+QYi5eKzAfySVpR1+46p42tTk3t9fYa8ssTnMNbPHXovK7gOLK
	 ZzTYD4cvHxMlEssUwvu6H+H/m43oJxRQZAp5dYnnlIm4BSeKwTkipZ5LEQjLj5h26ADFZ
	 kEFtePeajzKtGu/t95pqmG+tcaLpOMkjLpkNkgqd2eGMrJXmymfZv5YrSshrlyDecUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxd9QxLYu7NYwu3TwgWQgezurSi3SqkMFXkMYpDzqRM=;
	b=1Jerlnh7+FsUGY0jpLs9mzmoq0Y3E13Fo5I8fDkG8sgFEaNYtArCsuBYiypW1oifbpSs
	 aVlTi70Wf/AA1MJr62v3WZ/IziGbfRTOznYgKIYmwfavD/HvatW8ABoNSYfsLZproJsYJ
	 SKgOrSuJ7ZgcHQGnLMY4e7RFLT4d6OpsgL6V+m/MWKiJnJjkAPJ27by22Z7PPhI087Itr
	 2mYJfqqC58n0lYcr22gE7uNRIpN+SgwVdUWQfXQZcRo705Qp0dyg8V0WyxyUQPyPZWFWD
	 LuJMEyJ1ia1Hjq8MvUrOoLGsK6pyQCcmgOZ46u5RrkHXJ8e/rD1sOPCaE9uq++NAHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IR0s1KK4;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=UwTelrQX;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4776606A31A;
	Fri, 25 Dec 2026 05:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4776606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IR0s1KK4;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=UwTelrQX
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40H6k1324655;
	Thu, 24 Dec 2026 21:02:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=wxd9QxLYu7NYwu3TwgWQgezurSi3SqkMFXkMYpDzqRM=; b=IR0s1KK4EAVY
	zCsTb62ZeiQP4BXlA0DOFQJAmBwd3mtcGvE8hXrmCqi6xU/08XcJCaxXVda5H1WZ
	xLZHCCxDUVLVnkZT7rAz08fDKUHuJVAuEmYfQ9Ve5iMzn2G225y4NjGQTU4Nw+7f
	xv6g/tK9jre48372GaS2FK3x4C23uj69sFT/+kFClpm68CRb0mOlJNtdQvaGZ1jW
	h+vzIXzLtTQ42qj9Sba1e9livOJcHEpal26fO2HH7QrvG/PuptuCaaSgdTAzHc5h
	onxpUoj2KfIt10Jlzjq9eHZPkbBs93/VdhPQCuksi8oINh0C6sdOOq2PaPx8rCD1
	VZIMZ3PcYw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jrm4fqqw4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 21:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174958; bh=wxd9QxLYu7NYwu3TwgWQgezurSi3SqkMFXkMYpDzqRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UwTelrQXnGwKAqz9u4PXX9Hh328Lt0H6O6G8Vhb90YpKUxqltpw6JHHSLz+AzmI4N
	 fkYuzgt4jE99jYLUplLBNUF4XczssnqGmcEAZAAgd1ZPh8RsLamdi2Lp6Vn2kZkHR6
	 b/ZUWtQVVsu9iYml+pU9/a814ztwK6RBoRWbkqKCXaDRPK+BLC/K9bJk6kqEo++UPn
	 Qu2OwUkY9EPSmRI2rs1lsR4T1l3C6Btxyhi9uyMJEQvhy6omVmqcrmZ4NhPfWQROoo
	 imQ+A1DxDY+xNzpNMVOM5ngRZWwRvmesEBSEHDQd8+LnmTkmCuxhxYoVtHSREmbJ6G
	 4ZRoNKf99Mh3Q==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id DEFDC40747;
	Fri, 25 Dec 2026 05:02:37 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 36B4FC0090;
	Fri, 25 Dec 2026 05:02:34 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant.Kumar@synopsys.com, Nelson.Costa@synopsys.com,
        Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
Date: Fri, 25 Dec 2026 10:32:27 +0530
Message-ID: <20261225050228.410330-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayVovfkZVZeJffwB@monoceros>
References: <20261218071053.127477-3-prakriti@synopsys.com> <ayVovfkZVZeJffwB@monoceros>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MH8qoyxundngwy8iMPo33HR4P25H3zl2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX5gb8mD84t3lO
 T1yM6izBX+zDuEdFvfzthr2qcs9/cXUj2rw1jF7vIlb7ydYt0gmMPCQMcn2aieR1O8LtFiff6sG
 KLx47QFxcODgjpGpgywLkWdlb/zrWGw=
X-Authority-Analysis: v=2.4 cv=LOrz05W9 c=1 sm=1 tr=0 ts=6b2df8ee cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=4gSe1Bui8npCyUBaZNsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: MH8qoyxundngwy8iMPo33HR4P25H3zl2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfXzVqR+FWvFmzj
 miUUdnWma4kmadnHO3TLrsTRJdlFDGQx5B0FE/bhtu8OXoBF+Zaj9VGBiMaTanJqjZFiplHUUaJ
 i0TV+8EQ1xwdI9XjVbfxeg6LTmUsXsXNBm3iEN8U9fggCSoBX5ozlYdlfytlOBnbBhgXRIsUcBK
 NA5bmi6Fj3tib4HBSxOT7jk11mV4HOrBmbuGZTFUiTfSWA6s2vCk7M8AqzAJ3C/ooqXAEI5xGEy
 uPY7jk79ZUkle+b4Qit7VlW9+KAGLV9vN2mutNHJ9OVuasJau7eb3IVsCobon71V7BpleIeAfPp
 4L12rkPy7qd7yXt4NPR9fPBCna+ukoZd13GhEGgALsQ3k4U+821GJhk1kPXO07eZAu7qeGc7huG
 BtIK9/oxJcZv20/nLtcqJ117TZEdoTOk1+LQPEojxmRvfWhuwY0kvXJ0ryGds8xBUOnzEfZRCrH
 nm1pxZM5aiSuGJVv5Mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 malwarescore=0 impostorscore=0
 spamscore=0 clxscore=1011 adultscore=0 priorityscore=1501 lowpriorityscore=0
 bulkscore=0 suspectscore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

Hello Uwe,

On Fri, Dec 18, 2026 at 06:11:12PM +0100, Uwe Kleine-König wrote:
> Please don't include <linux/mod_devicetable.h> as it provides more stuff
> than you actually need. There is no need for a replacement, as you
> already get of_device_id via <linux/platform_device.h>.

Thanks, dropped in v5.

Regards,
Prakriti
