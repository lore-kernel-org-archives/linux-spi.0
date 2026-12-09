Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837087;
	b=CycatuVQFUWIVTihArIe6ZLI9/2J8osT6OE1C8MmUjSGG8tJK07sSKqesUEdxyzoctnW
	 544xkZAgH7zWiHyw7ko81Zo4BOC6eiw1IVjFzK2dlJJCQKyP0ZC3aJRGzcxP3WbK2zSt2
	 iY85Mp57H9gahCghIlbuYzubaUagyZ4kEVKVbQmJxPg2AI793UphdnMeiophbFZR/xn6R
	 tC2mt5sUi1gsF+DpCJOE/rMKB25dcHLTyOFvByTbCogcuwcE1cl8bWRR67kJUGGOx+z6D
	 1yFfbhgzSOtQWRgwnCHlYsx/KRc1bnRiTidxvXH4obAYIhrUNo2EaskaBbcMjc8vNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837087;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=B8/RnxEJMVOBrwlGKSlg0/2CTKcSwDRbXRTNiSG6FiI=;
	b=Z9O+YNr6aKx4jYEb9vzK2gOnusMYEaT8oURFXvje1MRQeUSyqgSOA2BQR5HSkk+5KfG1
	 seOtfUpV45Mh6FhfzJpknoqfJgPD4hqAzLo7HgFlGbU/dY/x/Uabt/KbQwHLVKvs1IjrC
	 dVGPEMoh3Kf7Ryl5BY57yQEnih0375xgvJ+uSzVgiMFbJ8haMKo3hJpzfvz1sNnsrQxzu
	 sAkK9n8UEP4+9uBgTcqS3FLype0yxDeNL7adrMEbtxyGrWD4hLizJyUgSwLQ7eklKHZt4
	 fHMdK6f4WD88TeVcxlEu+KeLva90FsRIySpXeT2yvl+0mgm7DoA8rLCNtMoXjjmDNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TkWTuApU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686D2606A330
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 17:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TkWTuApU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 824351A13F3;
	Wed,  9 Dec 2026 17:24:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55BE6601DE;
	Wed,  9 Dec 2026 17:24:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 89C9D11ED1FE9;
	Wed, 09 Dec 2026 18:24:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796837078; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=B8/RnxEJMVOBrwlGKSlg0/2CTKcSwDRbXRTNiSG6FiI=;
	b=TkWTuApUGoAOPh0jbu4cu22Ygoexqw0rhYEhckVWdhCcczQWXBRVs4WVdlonTVGLtF1rm1
	ioNICDJz0XHqzOVM5WHamLeXeyKMDD2rfAdYSg8fIya+XHwXHVeVi5CntO1muNnodBk4FN
	iFUWrv3ms02F8DmhUNpPq++BNYMWg0fvg9I4E3RDgiNqSU/veuApEZqGsq2fI7H54VHpI9
	CYOBwKEAHLgKAhO0grgxOmIFetz+4j6h6Xcg471GQ68ZUpN+uwPLe0G7eDij+LetQBLmsx
	WRz9zHSPCG9bm4rAmtAi2zIpm454j285e4F4AQzbE08TbFylSS1A6XOrsFqKCw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Witold Sadowski <wsadowski@marvell.com>,
	linux-spi@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 0/6] spi: cadence-xspi: Add support for panic mem writes
Date: Wed,  9 Dec 2026 18:24:20 +0100
Message-ID: <20261209172426.209444-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Mark,

Here is the v7 of my patchset that updates the cadence-xspi driver to
add support for panic mem writes to a memory partition configured as
pstore.

Sashiko's model was updated between my v5 and my v6 and suddenly it
began to report many more issues, most of which I'm trying to fix in
this v7.

Changelog in v7:
- [1/6]: New patch.

- [2/6]:
    New patch. The Fixes tag may look a bit weird (as it does not point
    to the same commit that's reverted) but that's because we can now
    revert because of patch [1/6].

- [3/6]: (previously [1/4] in v6)
  - Only clear the observed bits
  - Add Fixes tag

- [4/6]: New patch.

- [5/6]: (previously [2/4] in v6)
  - Adapt to the previous patches, because of the change made to
    the cdns_xspi_set_interrupts() calls

- [6/6]: (previously [3/4] in v6)
  - Adapt to the previous patches, because of the change made to
    the cdns_xspi_set_interrupts() calls

The dt-bindings patch that dropped the 'interrupts' requirement is gone.
Sashiko was complaining that:
"Per Documentation/devicetree/bindings/writing-bindings.rst, bindings
describe the hardware rather than driver capabilities, and should still
include interrupts even if a driver can poll.".

I expect Sashiko to complain about the CDNS_XSPI_SDMA_ERROR flag not
being checked after the .sdma_handler() callback. I think it is bogus,
though. My understanding is that this flag can be set by the hardware
while the SDMA is busy, and we only call .sdma_handler() after ensuring
that the SDMA hardware is ready.

Cheers,
-Paul

Tanmay Jagdale (6):
  spi: cadence-xspi: Clear IRQ status flags before each transfer
  spi: cadence-xspi: Switch back to cdns_xspi_set_interrupts()
  spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
  spi: cadence-xspi: Set bus width flags on device setup
  spi: cadence-xspi: Add irq-less support
  spi: cadence-xspi: Add support for panic writes

 drivers/spi/spi-cadence-xspi.c | 179 ++++++++++++++++++---------------
 1 file changed, 97 insertions(+), 82 deletions(-)

-- 
2.47.3

