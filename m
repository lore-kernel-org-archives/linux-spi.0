Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=Qukze2/35irj4pwCUAN58shNj76ffctdRgTdPJUZ/vSZQeHA1jCPlTw/BWKMB37EbCl1
	 PU2ORV/z2X9W6CR5LTnTuzR2C9dXbK60CAR6snZfwKM3HKts2FiA8Z0qWeh1fjjRcjDtQ
	 DgyH92WlbNV83TAkfIL7dIDpWzyEYeWKuv2heEUqM25To5F3RYyc7tswv+QlWI6Mcpidx
	 4AWw/ON8lXr/aCwv8EOI+dkStc4xkeluSlL1P55bepScfV37+p5RzZ77cIPq2NTXjXZgU
	 OoKexfIWKzPVISwjBxjoo/U6+BNmfI68Lk+YHUXTJQb+dMjkmURCWHALs383qnLhjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=RXz3Sme3kqKKQ0yOQr51nNh1z61lONlGOLIT+5nFQ+kBV6CekCO9AMMQWkINbShZFz0Y
	 7N/P8vtiQkBMTA0X5DOimjkOjx8dMKcoejeuvqhQ7aRgUSkdbz5U/iVsOUJYUtAXEGoWA
	 jASih4W6k6AX2XH8T1rw8JYgCo1CFB9QKhpQ97/teejA2vdbXWUZAiVm9rF9udg2GH7Xs
	 QwQUtu9rCGA/D/vQ5RNyY4VFdQXQdVODU1gCdeHPBqQTkMk+rWN0P7E3+eoIOG4Gle3+q
	 Cchj8ZGiZhdJbwLUP83K7eD0bq3awLtJzNDgTHMjU+kdbfh1c3+p218m38bQPyrJByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A988606A336
	for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 23:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A988606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-57-YWpxtpNvMWelc1MnmPCgdA-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: YWpxtpNvMWelc1MnmPCgdA-1
X-Mimecast-MFC-AGG-ID: YWpxtpNvMWelc1MnmPCgdA_1797809425
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so30551745e9.0
        for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=tARfC92YB13d2fZvVMUL+ErW2X9rGmMxkSybO+uQLtkYBpn8DA4x5Gp1fCG6Cn2cBP
         6vwVRcGEgWMMG/USZzevQpp8qG5nyUyN1oaQANXGE6NiyrH0hAW5w8QxQHu2pCN3WRDo
         oCJO6ae3eyvF8oQtoDcoFxk1jkXo8qKwg9ZIWqhlUlt88EJG6vOscII8E5dvfZn49oBM
         bQNuhLoREuPEOwRRojAuUeX6Bx6FlMPe95fSKpXJObOBLkAm3FkIsuVwBV2DNQvoNakk
         P4X/HPHN7lXxWqXtprxthNg4V/ut14sU5RVUmoNVEyrfeBXl0GuGbLVOuZ5kPItoUQn/
         LD5Q==
X-Forwarded-Encrypted: i=1; AL+hErHhDYZF610iJe+VVysL1InO1SQ2PLSfjCKV0EiTnmqfrqvCkIUBqoKdtgwZK22vCjeFrmY03swv380=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHaTr0m1NOyzkrbqoGncgOch6mGOmPYLSO8IDl59vRZ4z3CS8e
	9gkGz1FK/lp2VJCckLE/1/+qX/deTOt8Yvy6s5vA3xfGnIHsLiWrPAdkbgV60JU7CszQdQTqUhV
	OH0dstQCxuRGZgk1C3O6qB/ak3guwrq5k4ZlIIZ+o8eHK8AdYMUlhE6M2hE2f+Q==
X-Gm-Gg: AZFdTZccxLOnYbgDHV7F9jeGu0ZGNA/ng8bHwgiew5uC3pCvYJ2EdQMRU1Jvvsjt86k
	h42BXrRfEFHm0S7sd4AVeSj5RskMyMvzG5A3vYmzLbYczwciTTX6KoFiJePUTz5PO3AvVZ2oWxU
	MW+9kfh/dIB3zgBih314KKJeu5DXlkJNThNXI1qA4V5BNALOlnUBRgSz57O8yy6i2dUGOmizBif
	B+hQNj1WKBRTrb6SmJhMMfK5jz3+MJXqeWpuDTurMTeclTWVWNszqwnnkl865ebVKH4EvcJL/sR
	rmp5DHWnKBUXx7TNF52R681MNO4YGd1+Q4dpCz2wYh8Tt6oFh1rN1paXm1WYJLr/7NAcK4G7sxQ
	uRUrSOqGX7WrzFAmz0PWkkAL61ADmSI0Melk2thwnVzhuXFttUvMA9g==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281955e9.10.1797809424821;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XAls72AWA7aVn0wDly_1iYWReEnb9Ku6XvsmZx_lXgk_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
