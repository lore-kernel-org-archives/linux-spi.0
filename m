Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032072;
	b=sYR2Pwt2JNKiR8CX4jtb7xWg/7t128vdQz7B8M6hZ+XYdPofiDUGIt3lQVdhYRtBRKW/
	 3fEUhD3LA+CLOiceZs4yVpxmYbB7GbgQsSVUQ2k0oTbJexu+4ky/lGLRCWFxF7ueyvAIq
	 JYLuDoUAddLZcKd64NJLNWTHTSvB/T0wMFRC+oH/g3WHTLsSyl5nGjVkMWnjt5d6Gpqj3
	 aqCAPiTuTDESKy5F6XNoc16rSDiw+UuoU4kEc94PhoSvbVCssjemKWADkfDeK5+tvOE4+
	 uq6w9Q/xVoRGi65kGhFW4HDJDwW+H3OAdsUFkdFCgx5MApGhL85J28YxLr5FH4s4HPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032072;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=;
	b=HHkIfCFnyyzuGjaN3lF19KyBBiO/eBtETQwUi9qo47wO5t7LUBIjxkUPaealtmCgPE58
	 HbKcjca8Qpn8J2400yFzqqe9WILAF5Th5bex+EhZH9hW0boaqdyVw5J6+8G/WaEomt5G1
	 88b5W605H6H+Eu3PV9x8hQZm5pnxLicPdbmON/p/tmmfTmoOw+v/o9jDlADdlPC0ddZvy
	 9/oaiv1quRS4t9cJX2O9RpvELnDW7dy/20l7gJrv9UQT7F2VdeQIRBuoVQj9XQG8tYYlA
	 lqR1A7nkPps6pMfBG81waiAj2Csyf1DufhTXrfOoSI0Pz8MkNE2Zdu1ozJFhmyDCzeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=oRHbcDoz;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HxDTyAhx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07387606A331
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07387606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=oRHbcDoz;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HxDTyAhx
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	 b=CG2GSaxtB1BZPVCH5fn2mPO584OpdS1SFi0fbEgEXB2VZIgnRWl5+pgphzd+KINeZDMuG8Bq+r
	  ED2hwwVpFWEGBWomBaJWqOh9uEhs+2meet8LuP2c9yb4yMKqp1Ia+HyRLs4P5nqYyfrS9T5Use
	  lHJWJmYYtuD6QcMnblZvg4Ag3nUihI3nL4kVsI92j/lfUlQfbrqmNouvhDVRPsLsDoCHyR7oQG
	  HLTl5rdc/6Y+bnWNH8/w3jml/3ovzw3qRb/CG4nV1xcn74ARiG1LnbGAp+CeEpFDF/XdR//nu6
	  /LXECtnOILR5IKLIYn8erpa2bS1KryyibwaaxW4lyOcS3g==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	bh=MfUtDtKqSuSenEI1qSv6MmgiGSFQBZbxn4y8fLL202g=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=dH5mNubSaLOV956BUK5B3c2PcUXWc6o+PcdFjIF/VRhvc1eqNH7WOjj23cUjwvhn6SR9QS8EZ9
	  n9MT4VeSeTSEBnMl5HsZiFYXnStEE0wtQxwcJbbyxaBwnp7TIyYKfbacCfpRv6Vja2xkx37IuL
	  ksvGWOIjuYXNhkGGpgRDBzIri5zl+cqbEbNVNId0r3YrOGCXk8Ug7e+rg839oRkZY4oP153zi0
	  FU2D66Q4eXOPLTje7M4v1fm5fjy9M5QeO3K/j1cNosVYHZyc+WUuuQ3DXXk4320zQqTa8bQq2M
	  2M8mjuFWZ6u0eQGATpsLRFpZcNWUDezMhFnZmWxz4y3UUA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=; b=oRHbcDoz5wJV+DF/1c5nzqUOpl
	uo9JHjInYyh7bxXe9mq7RA80FFQRIpqPsaggluz0f6VP1QMBCE848Lp3dra5mZCLlFqz0hsx3LLNf
	9jzV3dpmPfrjKndt1XYxi65HRT27Qrpa0RbIAR8Vz6lFJfTUGTa60s4niia9+x6Vhpj4=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-00000008A8d-24nF
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=; b=HxDTyAhxAjNxB+WAWssuzJ8jZd
	ghw+Nj9chuTtLU1SqX4IjDNY2fhj6Fn85BfRddsfwkI9jaD0IkNl1LBJhYFTJIEvghi6UkYATq4ry
	3qGKjuaqLZSY4Qff5PLEQ/iA1OnH3X/MeNn5tFUv/ls2JWkMeEEwssH2lTIEV61LnU5w=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA84-000000001nt-0wrg;
	Fri, 11 Dec 2026 23:34:20 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH v2 0/9] spi: virtio: cleanup and small reworks
Date: Sat, 12 Dec 2026 00:33:58 +0100
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNQQqDMBAAvxL27JYkNSqe/EfxEOO2bhGVJIYW8
 e9F22uPA8PMBoE8U4BabOApceB5glroTIAb7PQg5B5qAVrqQmlZYZdjWBgT+8gzupHstC5ojCn
 zUhtX2StkAhZPd36d3Vv75bB2T3LxiB3GwCHO/n2Okzq830OpP4+kUKLpSidt3hckqUl2HO2FI
 7T7vn8AczwKqssAAAA=
X-Change-ID: 20261208-b4-spi-virtio-cleanup-55574725c8a3
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2067; i=francesco@valla.it;
 h=from:subject:message-id; bh=MfUtDtKqSuSenEI1qSv6MmgiGSFQBZbxn4y8fLL202g=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHXnR3j7n3Y1cnuh2vdSZpJ6iF/sk4ea8zmvFXkcfK
 D53ep/YUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAExkhjvD/8TM69M+dFw4fiXt
 lpWz0tsb85NNuzOk36REvzmoP22CWR3DP1vX//Knihd/qX75etHydzsSlliqs5yz7w2V43FWrma
 ewQIA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: a6d6938dccd3270411d863c942c66931
X-AntiAbuse: ID - a6d6938dccd3270411d863c942c66931
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA88-00000008A8d-24nF-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello,

the series contains scattered cleanups and small reworks for the
spi-virtio driver. Except for the error messages harmonization,
there should be no visible functional change from the outside, as it
focuses on removal of unnecessary or redundant parts, simple rework
and reordering.

The only thing that may seem off / strange is the addition of the
virtio_spi_translate_nbits() helper in patch 1, that replaces a simple
direct assignment with a switch case in a function; while it slightly
increases the execution time (we're talking mere instructions, not
seconds), I strongly believe in clear separation of namespaces and thus
decided to add it.

A couple of issues / open points emerged while working on this cleanup
(delay management and cs_change behavior), but they will be addressed
later.

Thank you!

Regards,
Francesco

[1] https://lore.kernel.org/linux-spi/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Changes in v2:
- Rebased on spi/for-next (20261212) with conflicts fixed. 
- Added missing note on warn->err promotion in message for commit 8.
- Link to v1: https://lore.kernel.org/r/20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it

---
Francesco Valla (9):
      spi: virtio: rework transfer setup
      spi: virtio: mark virtio_device_id array as const
      spi: virtio: cleanup includes
      spi: virtio: drop redundant buffer pointers
      spi: virtio: convert to cread_le accessors
      spi: virtio: simplify transfer_one return path
      spi: virtio: use variable instead of type for sizeof()
      spi: virtio: harmonize freeze/restore error messages
      spi: virtio: rework private data management

 drivers/spi/spi-virtio.c | 165 +++++++++++++++++++++++------------------------
 1 file changed, 81 insertions(+), 84 deletions(-)
---
base-commit: 60ad7538b06b12d9deba6de8cd3b64e74d09f573
change-id: 20261208-b4-spi-virtio-cleanup-55574725c8a3

Best regards,
-- 
Francesco Valla <francesco@valla.it>

