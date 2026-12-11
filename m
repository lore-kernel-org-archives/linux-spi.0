Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024027;
	b=X+nWCkALrSe1oG348GRMp8if5TWI5mfJ3kBmEXuZlNRdcIbDnQat4f8KvkygZyetaaDp
	 qabjxp8+o7o84KG9wo1PHj0/gb6vYkkguSBraEj2rAn839q9ANGHtlbm6m/6hC/QjiZSO
	 SWBid+ufsxKdkJTsoxbtY1h+n7eFc8BfoRG6iAQqqEYPlUQDEgCMNDs5GcAXiU61OiWW/
	 tZsYJNjn893ULBFxwye+CFkCpMOis10zYBTdztpmlwl/h61RXV5JEFYpAlvvBmjJAqEEm
	 TgNnuPGDiaDe814UBdgLRPMJoFd/tIHrSmPQhPBTF1zkQH1+TrK8yFNhRiUVk+2WMeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024027;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=;
	b=D0ZWb+XBfKMeJeoKXqBnOJfczFufL9dbQV2KuM1TZfl3uG6Ue2FENjN5C92/NWfDoo/V
	 ItOf7hYkI9FCay5ineu24jvzGXI4nEyDitT8/6JyfUmV9ytvGeomD2W7TD07eLXsjwmoT
	 ho99i/Y7gnh43VUAq+OTSuut4wkOCbzT0stdAExL8zMHOXeaQ4i7GDNHagIi0lpoxHPqC
	 +wO3VAScniVeWOdI5He8ZRRklTaJfH1+tWYiOA1bcEopI1JNuOSTKJeRoGSkTt8h9D0I/
	 gQRoSUZCYFAPf8N9WlpaaICHdtHBCLV06u8eTqPgqYsyvUpA0zbsy9YxRzwfhvSByYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=jkXB0aht;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=JYl76271;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A571C606A31D
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A571C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=jkXB0aht;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=JYl76271
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=ZzWa5W1+TPDhiA9tgv5XC/vNozG+F5T9KVzcdDeG3xH4El8a8D74Efn77MSx7Cr6znF5QbhMMN
	  gKNAFmxJj5u1kyyKYaFQ9QYZ7QwR8Ew6y+NBrPhvxQ2FObHfWGwdTmNeULNExkDRJNul5oFL0H
	  fgafuQMTCblUggvLccSoK0mwIxFnBppreFF4TnlbLhKSpJbWG30ZbPwetUur7o0zEOb3mEXFbb
	  7sBYwbQdSiW5upWZrG5rakgnAML4nrp+pf2MRXnZfAqUUNcqwK8azwtJK+IaXUvI04N9YtMAvK
	  A8LLPqDnr5kDysbjy/Xz7futFwDyMViaOkXZ5m0eGEB27g==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=7MhImJLUhiRtPr4mDz9bPtOeZZgD5/1+78n51oT3ud4=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=FAe4vojOCe9Xk5DrvEnt32WoN+Yno9w7OhkbconIUbanuO0kqaBazQhYcw0N2lwVKPguPrdk+o
	  SHDkUz6k8legFZUqGdBvlTjgiYUaBssmq9TDlV65hNodsH8MUfwYRAH7jom8kXNjwWtZJsA6VA
	  RM+Ne53FSwQ9daOeTdbCWAwzvlMmIfXvyctdm1YPXJjRj6uBiLBvpqSAU75BayXxeG+BbE2dfe
	  ZfgWoo/t1tibmIp/8lwln1t27LEn6e/ks3FDeiPPJw/H18+FgvzcQDkd4QVaRajYkYFBfUEJFJ
	  FaLPhy712NVidy0RowFy5RdjI5QbGKwHOX66ZYFd5Zcpyw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=; b=jkXB0ahtRkc+p2v4kecsyXIEe0
	YAlrxT3j5gOsjeSRTx8VXjpUKgtgNK6mNVrxv7no8BsZLMTDlr/H5hBD1MT3deLVbr2zrxUlyEfEd
	SLpmqLW07Vot65pLwFMWJ8/KQI50yIHgOJlpu9o+ZuqVknx1eaTVseoaJIfhlPyXKe1w=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82M-0000000552Z-2CSr
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=; b=JYl7627165TBNsYAoXIkiQ5Jbw
	HhEJsa7djnB1PmPLvuSuC35bNbl9Cye/7+MZaM1GReoceOJ0rlJW09InSaNqTIA9DisBHK942v6nz
	OTt0Hc7pWYE9cIx/jVIVINSys/OhmZbBQQpf+N3H90Km1WWqtwALxJG9VJdQ263ktKsU=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82I-00000000AG6-1OaG;
	Fri, 11 Dec 2026 21:20:14 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/9] spi: virtio: cleanup and small reworks
Date: Fri, 11 Dec 2026 22:19:55 +0100
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBAF0KuEv3ZAU1MlVykuYjq2U0oMGZWCe
 PfSunybt0O5CCu82VF4E5U5wZumMojPkB5Mcoc3sLW9NrbuaWxJs9AmZZGZ4ptDWjM557q2sy7
 24YLKIBee5PN/b8NpXccXx+WX4Ti+hSHyYnkAAAA=
X-Change-ID: 20261208-b4-spi-virtio-cleanup-55574725c8a3
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1957; i=francesco@valla.it;
 h=from:subject:message-id; bh=7MhImJLUhiRtPr4mDz9bPtOeZZgD5/1+78n51oT3ud4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymWwvft61sYkKMfn1N7Hr1JuA+9aG6Q7lR24kXZzNu
 VfnsMejjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiNX2MDPOdL/U8XcDwMeGq
 U98TP77317NqepmEC7asL2yXujy37iTD/1yekmh1Q8tna1VrbFT+tLo5LFBQ++oRn7FUqDRWbvU
 SZgA=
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
X-SGantispam-id: aae3ca1d71fae75f94b9ca0f50ee5cd0
X-AntiAbuse: ID - aae3ca1d71fae75f94b9ca0f50ee5cd0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82M-0000000552Z-2CSr-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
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

Note that this does not apply cleanly on top of [1], which I sent
earlier today; in case that one gets applied first I'll rebase this one.

Thank you!

Regards,
Francesco

[1] https://lore.kernel.org/linux-spi/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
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

 drivers/spi/spi-virtio.c | 166 +++++++++++++++++++++++------------------------
 1 file changed, 82 insertions(+), 84 deletions(-)
---
base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
change-id: 20261208-b4-spi-virtio-cleanup-55574725c8a3

Best regards,
-- 
Francesco Valla <francesco@valla.it>

