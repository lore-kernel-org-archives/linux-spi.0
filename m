Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383966;
	b=iqdNNhqiaE0HeNtTPpTGtTeKjaZQrAKNLZpqhTbNI1k0tRCFwAeAPvza7tLFuvl3Np6M
	 0ABViTmObRQgNUM9YJdMCuQkorPsPWeGrPLz2g8Zd/9dNB5KQscOAfhtD1l+XknXrdoAk
	 hnxULQl+IOoXTIo+x/BvqL+m2R4Hes+Sufs3xfe1VAUGPN9v9jnpuH1XYoKlSwC3EqwEl
	 Ld2lwaVCJ4Q+/watyGYRMLNJQrY4qnxm7FudQ0vQ51JMBXSuZ7Q7CD4yOLnvQW8SS9k2l
	 NaAyswHdU2h1eewZP+ZyITHzVMJNS9H39spzA0USKMysTFGXFvag/uMTV2m1E0ZNt5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383966;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=;
	b=JQ1q1z7Q4zzPTcVFLYJZQom9GCXV9XpDvzAZiqkHoEhdXZt7pdetJ8cNBaN7sLOHp3aC
	 rFe596YeUe1c+RJ2CAcI8M1xFkT6wjvH00X/DhxY5IqWGXag6fjW/+uEOUTecIwfmGSkD
	 kTUExyLW/fbI4OFx4Pc+rDd5v/qwfWCfjf/94Vq7SI4rkgkieP3KmQPjOEBsA/QIVpf7l
	 KwlrdjyvrdRzFNQcq50Tbi2oiEoPR9m4TYYdLsbRrmUZOzwHtMmXEYTKcJOm1JfWljFtk
	 8N7W/F2C4Dhr+si1u7vC4lMdBvB3j50uMTuh0R7L4YlUHo7a7HjZW59Wza5h6PB52dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=lzdlPdrs;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=rRvvLU6Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84D8606A31A
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 15:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=lzdlPdrs;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=rRvvLU6Q
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1798383964;
	 b=Yk6FCIkaaZmtE6/rvNiCq7tvSIdIpDlyWhzUkB1T/1BB6G9mxH7faZ1sYlO1F+CyDHRyedQjOq
	  85+9dRiG2l6cmHaRcOutZxbW4RjmqITDAiu1xU89sxkgm7R4Ie+Fjeim8ZnsjvdzovAlRQxBMT
	  qoj9B6Zp35iTbkX1y6dAMgfb9q/3uzbuzC5aFGq2ijo0xe+kQDsnbQLk4yNXKtvaXGYs7Ppfnb
	  DUTp97iYrEvTzG1oiCx5RZjf+azpVWrMLsn5naFFPvck66meCIUG6/7p3cQKftBH9x4VlTlhiU
	  iviXvlqLcLlWI/JlDHYT5mmCuMsg/gtsuiDo7wPPnta/dA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1798383964;
	bh=YvNQW+0MzBIW5h2rEYUF4iaA327lYMzxYNfLgExACbE=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=GfY862yKpMSH6pkW2kkJQTRkqW+NdaD4l8du/CZLolcB4v4ByWO+fNOTrph1GKIGYsSihtVxco
	  5Mg2YoYI1DwFHM/pbLq0p/oEGBHQXAXFshcByehq3qi1fbxzQrR0b5LAOYCXsF1Gr1qUhLUF3i
	  xt10NA6vzkC/fyYY+WODYjrGSB2rgDJp6XsBBdPDFpY0/B83VESP43Zyh4bihd7VzdfX1m5YbE
	  lI77DExILsoVQ6ZmC0b19NoB9tpWn1Ckq4yxSr2Y0MF/M3+WTz2oJWcfr3IUEzlyOX1sxei12S
	  z1j6m8Gd5HkZNJ7JBUg8xJg8TwKFq38Z6Q5KMiNWRPlb9A==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=; b=lzdlPdrs5cpUyoGCXY5Pl4oDI6
	DbtGOGxtw67j4iyMphl9TPwwGHdMf2YFZtYZzQZ3B/SSsSNK0pr8HFfasfD5qbBrxgU092S+zrs3F
	pkdJ0RStyqfU138wa49cVi8f708wq7x9WwfZjtDilcruai1xhPyiF0j6UyVIiPM1Mk/4=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xhpoq-0000000Bz4L-2CeI
	for linux-spi@vger.kernel.org;
	Sun, 27 Dec 2026 15:05:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=; b=rRvvLU6QK+KPryQV261cWFfw7p
	/4jljUOMF6mr3254Ic6H9IKf9DmSwyi3ns9R70god5Bko1dp96ptY2ZaXD8TprAz6OzPZesfUM/lf
	zG8Z6BLwYqOjRBYfXR27jGdX45e8nV/1Z0nk9pjM/5X1pisAJcBnwWmZFbeUOBe7W5tQ=;
Received: from [87.15.232.140] (port=64218 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xhpom-000000004VY-1wrD;
	Sun, 27 Dec 2026 15:05:52 +0000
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
Subject: Re: [PATCH] spi: virtio: reject short successful responses
From: Francesco Valla <francesco@valla.it>
To: Shawn Shao <shawnq1@163.com>
Cc: Francesco Valla <francesco@valla.it>, Mark Brown <broonie@kernel.org>, 
 virtualization@lists.linux.dev, linux-spi@vger.kernel.org
In-Reply-To: <20261224073555.1581786-1-shawnq1@163.com>
References: <20261224073555.1581786-1-shawnq1@163.com>
Date: Sun, 27 Dec 2026 16:05:45 +0100
Message-Id: <179838394500.207923.14408819359159599047.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2506; i=francesco@valla.it;
 h=from:subject:message-id; bh=YvNQW+0MzBIW5h2rEYUF4iaA327lYMzxYNfLgExACbE=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmGmt4rn55aKzk/dKNVmVhikSdXxJ2tx4PlRfe3fE7OY
 dpvWhvQUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAExE+C0jw9m0SWZTpgpe3TyN
 p2Z7ovjUK5xf9lh0+rluSnxuw/pjRybDf6dyli7p96J5u9dEsL//fHRpvlO5VMuGtGPH7Wyf9qR
 V8gEA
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
X-SGantispam-id: ffbf2801efa3486770f1e73955c0131e
X-AntiAbuse: ID - ffbf2801efa3486770f1e73955c0131e
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xhpoq-0000000Bz4L-2CeI-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello Shawn,

thank you for your patch!

> virtio_spi_msg_done() discards the used length returned by the virtqueue. A
> short response can leave the zero-initialized result status as TRANS_OK, so
> the SPI core accounts an RX transfer as complete although the device did not
> supply all requested data. A spidev read can then return stale bytes from its
> RX buffer to userspace.
> 
> Record the requested RX length and convert a short successful response to a
> transfer error. Keep an explicit device error status unchanged.
> 
> A QEMU fake-device test exercised short successful and error responses with
> the driver and SPI core. The driver and full x86_64 kernel build passed.
> 
> Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
>
> diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
> index 76d73d4a696e..cc4694208a2b 100644
> --- a/drivers/spi/spi-virtio.c
> +++ b/drivers/spi/spi-virtio.c
> @@ -29,6 +29,7 @@
>  struct virtio_spi_req {
>  	struct completion completion;
>  	struct spi_transfer_head transfer_head;
> +	unsigned int rx_len;
>  
>  	__dma_from_device_group_begin();
>  	struct spi_transfer_result result;
> @@ -45,8 +46,15 @@ static void virtio_spi_msg_done(struct virtqueue *vq)
>  	struct virtio_spi_req *req;
>  	unsigned int len;
>  
> -	while ((req = virtqueue_get_buf(vq, &len)))
> +	while ((req = virtqueue_get_buf(vq, &len))) {
> +		/* A short response must not be mistaken for TRANS_OK. */
> +		if (req->result.result == VIRTIO_SPI_TRANS_OK &&
> +		    (len < sizeof(req->result) ||
> +		     len - sizeof(req->result) < req->rx_len))
> +			req->result.result = VIRTIO_SPI_TRANS_ERR;
> +

The logic is fine, but I'd prefer not to modify the actual response
received by the device. A possible approach here would be to record the
received length in this callback and then do this comparison directly
inside virtio_spi_transfer_one(), using the RX length information
already available there. What do you think?

>  		complete(&req->completion);
> +	}
>  }
>  
>  /*
> @@ -214,6 +222,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
>  
>  	/* Prepare sending of virtio message */
>  	init_completion(&spi_req->completion);
> +	spi_req->rx_len = xfer->rx_buf ? xfer->len : 0;
>  
>  	sg_init_one(&sg_out_head, th, sizeof(*th));
>  	sgs[outcnt] = &sg_out_head;

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
