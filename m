Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665695;
	b=KFE3UCsccbMO2U0A6f4xDAXNFhbX/GHwDpwAr9OfclNYG2pIxR4EDxWxHNKqfXG7tJaL
	 yVSkzehe56oKq6kEPsWTxdNLIbPi3DgXDduBtk1cJL4nAIHH2/9gH0BamqR3Jcg6pV6yb
	 lmBX8W1FEZeFfMZmGUYVThkqvDDRoCv+2xYJ4xDrto+ptgpd+UV+gIJKLDMJsEwj+QulM
	 lswK2OBSz62rp7xnl/RbpWgFiResItq0APamA2bShmQyIzl9yogMPEQvP+cahCHXIpltk
	 UxqqMEZQ0av9WMeUm5qooiE5JBpuqlVIZzLDHZp7tBYkufM7RfpZ7sNmpiR24oSVkEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
	b=YoQHlkdF7VdD9Ce9tHoPre+RKFaAihWFofhm7YQSzddWD5WsvKfsntyfmc+UQKCNTXhz
	 2DMxVUhg46+yJ8BoQwI18Pp2NgQfE39JmIqv9AU9yrmMigQ5yuvJtGlTKimusRHxlIQnV
	 QEORvVGcHI34WCWhpZc5WruIz9uC2nIIFoW/x25tGI5Gi0xgxyOjxyZ9Jgd5Ut94VXEfR
	 3QCq55+2oSbvMnje7vtwsTOis1mEz1IP2gbfawnm7UWaMa/PsOUYQAJTFDrb+ckSl82Lw
	 SW9qs5kmPOjz2v2fc4uwcnFaLsiG4XTyb1Qv0ZdCTOeLLCtWEIqOxiUlLVaQtXxApyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW3FZ03T;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A118606A32F
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 17:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A118606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW3FZ03T
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so24616685ad.1
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 09:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665694; x=1797270494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=IW3FZ03TDgs8/ily+m5tKxtV0x+qwgCvXJHu8xppfy+nVeQJwVDVLlUj01Yr8HsneS
         YZKvQ0jznnIAiQtWXqT3lxLBNNZUFuvfFWck0JxhJumbzD6zFEnplRZ9sjfyNc0UGqgH
         J9+gRnZFNUnGK38hwkfTV3qgTzA+6v3+l188UazTevZJOcK2rEnuh5904VJ5sKytVK/l
         YBuWtZ5Y4OHzAYIVeasdSlSSSKsNxFh4EGzEUws0UNWd+af0Y/MSiR2RqmAmv42Mzjjz
         EKWgSKPZqgbJ4VPtGXgprMDWtioDo07BeYyFNbWK/xdVkm1Eg24U9tLaQihSK9C6zEsI
         3Y6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665694; x=1797270494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kolhI2rG68YlVVq8HvbyiZLiYgLfykZ/vVWPiYrziQ=;
        b=EVXAgmxIHf4f3AaUZc1dzzOS2BSFBYedo1yLHPVjKDtSuU4lTkwe4/Ij5L9ZUIboUf
         NSfKusYfbPITr5KhQ4lMqWqHCJvUKG5Hd+dlF/8Sd+hEx+ZErUoMyc7WWuKHgP3eExCk
         THa+fhvAbM0ws0OhK5GXJ08Y/mVnu5D7fgcpNUQYq44IqJQOiVhrJj/n+jNTKBSiW3Ko
         u8ABiwslEXJwr7k0nQhBEK2Hn9L0DPOewDy+A8CuSva33CgRvcuS+U5IlvTC92QiIwfZ
         Yjo25xh5Dez5LaNRGXu7dY77JSK9UAU0KxkNMq2P9ACVPTB1zxGZ2av4TcxtUN7xtrVs
         X1/A==
X-Forwarded-Encrypted: i=1; AL+hErH4GTbwK9MdcDGzACc9IkiD/jxZ7LqQh/IlpIPEVlZE01y/0J6X75VMsPy4viqlmjFYKabk7dSNHn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+/cirANMXJjimPKiAsOak4YGix6F6ClB6bs5NTYCXu6nE219K
	Bp5uaW/YtHPAPv/2yxl6MQpUDnHt/xbZ1t7SSzVe2oVcO+T3eVJtNW6a
X-Gm-Gg: AZFdTZdUVa4ZZk3ZWdqDFN8wXjE65sdG+I9Y4xMFjQVW6buRbVlKAVvfrs/H1akQmkO
	kIK6WYicu85kkeFJInDm9hXIg2DihxupFMiMfhQZ+TKN8hBu3hcSFRDFUIMe+YJCwSE2BUwIA3Y
	YkmDBHG/LHuJbYrpF1MVWUN3hzl3wEjK9w2CU4rDz0G5ZNeg6RPGRmUpESy50vAGUibS4frNfok
	D/uNRyK3Fo7cs6JqEx+d6U0V0k6rD8X/5eyBneY4+xV3ykcQd6DD4lqG4a00f7JsVHA9TJvZBz1
	A8F+uCxJssB4zafRJt2ox70cc9CfF4/sRFdFeZxqn620JrDYY8ug0c2yU9RsLxXN5aFFwIJbSyD
	E0c3YMT+crHMAsdIuLsptkidfsi1scqwErLooJ9U+ATgeJDc2Nnjd9EmHbkTw8oBQU1HH9G0hZU
	2fCki/KflQgzgZyTRKe1YLiHDQ4pyja4r+znCRiEw5DEqtuvw12ce0oDDj/Z3jXNYRPdD1jMkOS
	Y4NLyU3/ab1Zex6kZtZL02AsMwsswRqiJ/Ys5liggbrCc8TXaCySmJQNZQW/jr0BiHoQde+m0PK
	w0Nj/vjS/0ukkt4KaJVIh/cmkFqX9lKPvGFluVSm8TORye3qQpuqZVBT/UUwfbcwRSpIaDhdB9L
	qN91PcGRcMauWnCour52d3GD4a8q3ciNRyJlx1fL01fM=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr97606325ad.31.1796665694220;
        Mon, 07 Dec 2026 09:48:14 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm54548265ad.74.2026.12.07.09.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:13 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:48:05 +0800
Message-Id: <20261207174805.4047-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axbtRR9crCH5hYGu@SMW015318>
References: 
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

On 2026/12/08 01:30, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
>
> Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
>
> >
> > pm_runtime_get_sync() increments the usage counter even when it fails,
> > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > instead, which leaves the counter unchanged on failure.
> >
> > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > ---
>
> APIs pm_runtime_get_sync() should be removed after convert all. Can you
> grep all for each subsystem to fix all instead fix one by one?
>

Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
without proper error handling(leaking the reference).

While replacing all calls to `pm_runtime_get_sync()` with
`pm_runtime_resume_and_get()` is a viable option, it would result in a many
commits. Would you recommend applying these fixes on a subsystem-by-subsystem
basis? If you prefer this approach, I can follow up with the corresponding changes.

> Frank
>
> > Found with a Coccinelle script that checks runtime PM get/put balance on
> > error paths. The patch was prepared with the help of an AI coding
> > assistant (Claude).
> >
> >  drivers/spi/spi-nxp-fspi.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > index 66cb58f95fdb1..814b4feefc8e6 100644
> > --- a/drivers/spi/spi-nxp-fspi.c
> > +++ b/drivers/spi/spi-nxp-fspi.c
> > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> >
> >         guard(mutex)(&f->lock);
> >
> > -       err = pm_runtime_get_sync(f->dev);
> > +       err = pm_runtime_resume_and_get(f->dev);
> >         if (err < 0) {
> >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> >                 return err;
> > --
> > 2.34.1
> >
> >
