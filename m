Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811687;
	b=EaulRDHJF13gyr50Qn7d86KAhyUdsk+3TwDL2NvRcera46gHzrX21w6XkSFiCnOAzd6q
	 FOkwcwifP3V4zDNXxM5ZeG3Y5AV5Y/pqXsItkrbZfcg7u3l80Y3pEvmu0OfOH86mOKHpJ
	 urUUKc/UKtPd9zUGunCS8zfLYyKWmA4PKBjBgyvYxmo41CyKc9y44PWhEKCVe1vJcTv3W
	 /7f8Pogme5Wiv+XXDsLlcztDYpA+Dq5WZXIuTW/MnpJm9pZGdRy8JMm8civ3jjRBS/fJt
	 NSzBlOFHVLzR0+LFezvDcsm8/aBWrul0C0c3Noh8ozFOTRU+cXhGH1FFwBZpltA1PdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811687;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=Bsl6GffLUW4c9nB4jKyw+OR0XCu6ru97XXfFKX2JxNJv1gHiLTCHndBeEeCE9oArX5kl
	 5hL/QVmmWfStuChB4cJfynLD6bOeOBTy2Rylrwr+sIytfqG9MoLxxBccL3xcqisSsJw3w
	 bz/LSYU952B9COJx9ZsTVnIMODlK4ySNyN6XVyVtMjmV5oz4YLH5ihnNLrwjaugU6QN4A
	 0fqUM5ECHD+56r7jtjmWaoKrGDClYY95y3KahNgBmBaOKZM2nTa6FqyQgCeEwpE187r58
	 AxE0MYVB4++pIRHYjJS0ri/FCG3OOqalj5mp4CHTEuLqvP/Oxa4Qvb142rSc7/QNx1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC5360A2608
	for <linux-spi@vger.kernel.org>; Mon, 21 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC5360A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=HpA4D+JELETYbNL2eZ8gNCgvH0NqUFvwySmkgq9//yQLwCV+q1uf2pTgTL0Azr/rDuiuOq
	xBBhkMAx5MCrUOvTpLjdi5MJQrjhLBTBZ5cUfqPrHYTPgXAo7IiqZJ704qyAk3kawHNFJl
	4IF7the0HXNAhi0i1rmg7f7iQzy597U=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-58YfJzB1NGKWHqRSc996JA-1; Mon, 21 Dec 2026 00:07:55 +0000
X-MC-Unique: 58YfJzB1NGKWHqRSc996JA-1
X-Mimecast-MFC-AGG-ID: 58YfJzB1NGKWHqRSc996JA_1797811670
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so3770965e9.2
        for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=HEZ/xKa3iBmaLQO/2bNHUOtFlT+uiFs4U4c46PMSjYFc6BhhBmMfUDRCsokVOuMHM9
         dCLdPagp/2PDo9Xl4Y4AHiNi7Qmfm1ylYpXVWzCvB9ejrKfUYRE6QrfO3QjRrI638G3x
         hh/lJLrGTgZLHHYOi1ackyYye04QR0/POO1L9+4Gxclx3v0fuZGYtMPaqeIDQ2LCRHX8
         u9CCZ8E55zdjYI0PTEp2hLQ9prlnPXhl6hobEzb02w43RKxc6Q5UDAeNTK8J+witYD7T
         +v4DU+g6VD/PbKqsu7GSzfssjeAQIUkVT3xhX+Oc1TU8UZo2uWnoj0C+X02dmA9vSSZO
         JkpQ==
X-Forwarded-Encrypted: i=1; AL+hErFuzXg0igkSVSBZloQB0YFJXF3YLetCm6tg2DIUuWfpWkpg1E7ilc+Tt1oWjzlBJUG79uFGjv4gNvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHchyjmkIkgpRFdVNJdRzlQsVme3S5M9RFxy/4U/TTWto+GTKl
	Go2Ut8FPfpeUmrVWF8pc2hGsUcuWcYUTDosk7xlwDBjAfgNOspvFDs9KHhh6GNI6jtpAy6Tmafg
	n6898Je/ghTl0X6C+BWJmEqg/kq19m//3SAiw47YQXObeUvPsyTHfbgMYZqa5CQ==
X-Gm-Gg: AZFdTZeVSrZIFNpatMajUA5kXucNdR6j2vvWNF6PHnEqxgGymZAMWA4FtRgxEnmUl6w
	9EmR7jjHuneMyBfOtkIrertRkhQcoefd3oyP0Xk8ntAZX7Y4zwZ7+n7P1evuaravDQIxYThjSGx
	uXS/fRgtVUi/eS2yEu4jTLlH+Ui16k9oddYqNeL8g/Jf9Y6YbYhvKjlLpL2oeQN4Udz33KaxMDQ
	rT1mG211yFED2B4lTYHA2mvOrCW3cIOTWA/aEwySXbuVjBpDhh7kLuNN2K3KeOoawwUxBqfFwRc
	/RNamxZN+esOwhkamrz2gmFueMVEjwN7aDWLS1UmlyvOhtsABKICKPkpQ2dPYmVCMCP6IIPuRoN
	jM3oGCnSzk1sd5RAVfgD2fHZBqWbswchicMWZm2c7LJfj6nPPZk1hSA==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662375e9.6.1797811670335;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WG79jVqaVXISJBMj5EkJ-WcVmx_GAENeK2fL5WyNA-0_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

