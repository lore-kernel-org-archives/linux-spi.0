Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921429;
	b=SGxqiL73F4m6PS5ZLdVg3ynRwU668FO5NwgqMNQU/NqwybdzKz/kNdEpv6MjTQs8rD5W
	 f/fz7NucBKbQuuLYo1ecD8NItkSA36woluExkRu5D3ILMhSc0fDVCj+EU7fNDqR9prggf
	 tGsDDlzeUxZG3AOvFvkLa9Pj3bEpWclSaI2zyIwYqpL6bXynR+8tDbScquQTVq8i4H0rj
	 DQKJTgZ6UG7e4pgCDj7Vt5WmpgbyqLGySIM7TEv+/1kJrGA8X+22L70OPzi1RAYMrT19f
	 fQT9tohWP/8l5F4kAKMUmiRt865THrJdltwHF6r9XOkz5S3O+H3kUd3fwuFz0V2NkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921429;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dN3vliOQiRV+X0uSP1qsFQCFzrEY1Xc0aM0dz6xP11o=;
	b=KGYQVaa5WDgUpQFRhCAomBHbsQCpYohVa97bmMrxwIimISeA5hzpfZhgocBPbhe3a4wG
	 mLHc32jib4LV4mtD5jdBbUho3mzqkCQR7NmR+4dcby4UDikjvdsfJc4sYNt7yLVxbgk5K
	 z4GWoVommNEjZCrnS1WeAJvDukA35A6Y4MlrMSC6T5tAeWHyouzp9kG/oVEhXaS7Xg1nV
	 leCXaS6NpSgtnkQEI2ROIwulMtL+4Cl9QrLY/KLPssqiwn0F148LtQDh5jLwoC6rY9kX/
	 RjfnCIntUXwsEuGiu2GbxjMJvzL6CzPeEnEHbZSUJarXA8la3giasS5ZCYK7CQ6NwWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB0VzFBu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE5F606A329;
	Thu, 10 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB0VzFBu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6591F0092B;
	Thu, 10 Dec 2026 16:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921429;
	bh=dN3vliOQiRV+X0uSP1qsFQCFzrEY1Xc0aM0dz6xP11o=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NB0VzFBuVNEH2pgORTAr8XxSu82+wNdT/sxhPrm4277tWYi8Me0Gmbpg6lSCALa1W
	 T27k+ONFjDgcx7Xd6/aPT9Lgk4YVmCLBCoAZUwb4uEi3w2KEJOrb9c776iOxsZQS0D
	 rSC6E0Wa3q2utVgnQEjh4/1fGrotXWtyHcl1pfTr1UfEO89Fh6RP3RnxjuKFmro3cB
	 zginMToi0g2bCVRj2lbNJ3863QMScclsI/ffviSlAbFQ+ZJQkD0yeOtVK+ttgGb5YW
	 9QnXzijVdeuW84IYqGSreOmqJczofyRzAgzwlksksOEgX2moThXS+YfIxpsRNLZuus
	 A7/yLIkOYD8BA==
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
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Date: Thu, 10 Dec 2026 16:50:24 +0000
Message-Id: <179692142444.176092.15328537165369399840.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1540; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KLofQRgOw1XT27QCzdGU2d8pA7WckjutvzWa5T+zHTU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlbgTmiW2ezKk644eB8bYnPVsVojZt/9vpvdd/c1ibX
 KiVfsWejlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkxlyG/7lLXt36o7BZ4f2e
 gp9y6hWTZBx3V5xZ/rvDZKbUcuVnejsZGf43O6aezlxw4kHLziXGxT+W/1O+19jUXTD/7Qmnpt9
 pumwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The driver performs every transfer byte by byte in PIO mode, polling the
> FIFO status between each byte. Since spi-mem operations can span over an
> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
> long time.
> 
> The spi-mem ->exec_op() path does not go through __spi_pump_messages(),
> which is where the SPI core adds a cond_resched() after a transfer. On
> kernels without involuntary preemption (unlikely on embedded systems
> with this controller, but still), nothing would yield in between. To
> avoid keeping the CPU for ourselves for too long in these cases, add a
> cond_resched() point every 4 KiB in the data loop.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>  drivers/spi/spi-ma35d1-qspi.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
> index 1ec631afa403..65dbad6f63c7 100644
> --- a/drivers/spi/spi-ma35d1-qspi.c
> +++ b/drivers/spi/spi-ma35d1-qspi.c
> @@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
>  		val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
>  		if (rxbuf)
>  			nuvoton_qspi_rx_byte(rxbuf, i, val);
> +
> +		if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
> +			cond_resched();

This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
transfers but the driver asks the core to split the message into chunks
of that size so it should never trigger.

-- 
Mark Brown <broonie@kernel.org>
