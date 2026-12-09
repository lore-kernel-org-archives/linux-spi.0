Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825711;
	b=TxRuqCLiRvQxjk+brKBhzV16aW1FiawgdGnf4Mgu6fd/knVMngr/7zi7rLcuh+9eHoAB
	 Oj3ya4mSbD+eIRFTlN2fGklxVCv2Q/7rrjbAqgexCGNQuED9eIcDT0+dShdcw8e8PMT34
	 8cmPAFVPPzcHe26yrW5RPOhb3Fgm5tpG3bA7dmB2FiGjJo3/Umw5NzQtxJPdh/odYcsBc
	 htDkf8k6KnXVfmnhRamqsh1uAYUPDwyKsqCPl2iwVWyvnTrXSoLv8CMPUS2+4la/A1RG6
	 Wywco6qWUZO+vfkAwrJfWIl9fbsR2Q0/l6i2BGSfnECPPs1OBvg7VxmntMnuCcmWTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
	b=k5rqUkspNDJ+3hgUzYTVpK0HF8ES7uZH/9SIs6qXZwGDAsFbn86pT5/WqPYldY8VUgqd
	 Zcl5Fxv/4iclhp0IcjEiy5y1HvgVW2LOUhlAwud0USsZPZxL5g/dLfwINda1xBhaQFDT8
	 Zv0uYq1mSNyt+vUOfP9nPpYRRs12N64f6STCMxl/fevccK/njIrw75KDgiK0U9aIXm4TD
	 nBWhipaKKKV3R4ScSxOVz6FCt2YhOtECXjzu1HDzC1up1Arn872fh58/UCRjgpkKmVFs/
	 C3/htMRJdHpV/rAUEVLCMTNp8V/tcEv0rMoRr7+KN9tSZ+WMjJd/EIGbJHpUIGZM+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoDaj05d;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB12606A339
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 14:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB12606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoDaj05d
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so614549a91.3
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 06:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825711; x=1797430511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=PoDaj05d83HtoF5oJXLybY05A6zvLkVGXYL1PF4VbS8kiDkamKMKTTpeys82A/CMoV
         nZU2not/SAZ/E8dJ+2pr2wDfgKQD93YRfjezlj/8WWLHplxm20A4lk/vtqesbTQeNEi/
         QE+51i+WvdJuRlzYM9U3uLHK8BSNEdvHpfasygfz/qOqLv0NzT3N7re3IFVgZ5sqzrrj
         AP9loW6X6cUqaGIwYGyfJW3k7lgd938tcbB+bIM1vHQ/JWAAHf6YfeerKYAMVv7l1ZaW
         rL7efhIS5tV552PcGh/f2IDikhN0aSBULI16cef1OVr/A2JXAcSkt1XIuD6aphq+JHOB
         KNmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825711; x=1797430511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=oc5QzoUZiXsaylG3lPZKjvcRhkzI+JVzVJPkuJ3utaZKpJk6xt3knzulpsnCY7u6fF
         Sx4ePgHc7jHpc8u7v1mCgtKazQigZekYKDgViCTog1j3VSJUzAT2tLsOX72xU3AlqGAW
         yA0/KMRZD7rARoRIhtgkDKQNPasu2at4Sh8cyVqTmXq275aQDOYRBKMpByQa1lG3NxuB
         GuJN2UwvHXJXjNyOibYvjQkrvh8RoNe9GohONU1HHQ3q/rwhvuIJlfIHHxzHH1dGd8op
         yiHiOwgSKqvpN/xqBSlT2FnZfIpE8NuvRUAMtOwrv6wBz9aGTDeyEJszJi8c56kZFJ85
         nAbA==
X-Forwarded-Encrypted: i=1; AL+hErFklHpb+NjvQLkRNc4sCNBxD6VpjDl5eGZAFHSn+nEv3lnYs6gLuWOUfTq6oqc+uPomCyrFoMTP3Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5odtMJZrZBShgkH4zLlTTxAr8gZ5dS5kPihQP6rwytBZ9Juk5
	a/hTjGC4qA0uxQQm2JDksAFGulOOQLJssQCrBTiDOq8wG30xJvxOFs9k
X-Gm-Gg: AZFdTZfQopC00LoxvohoM4405nfbXQ43OASqlrlKAUuEGVmU1VhfTVKxnp4piCPxcrO
	LJGuRM+rGprsD2QTFKz1EywAqerqE7ee7lHJiwRr2umOpzRAEa12CQ9xwkgw4WPGd4Era5LXNsR
	UQbdb9M7y6gsWk0fU4D3SRK1l/0m8xK8gdxmqGmtuVXhE2Mr0kF/4QVQpZI+ltIRjjGgtln8e6X
	IGhMpIMFKYTeQ2U6DSR6F8QodT8d3ObIdZH9co1r2SaAx0epAFtmg9a/yfYkHGabbOhluzYcbHr
	4CV7zBWNXy1a7exry5aTBkDLcSc/+jYF8gmOIWiLcu5CEpdrJXezeFi2nqdf2eDEvfl8nfP4zW2
	3aP1d4I1+OkjUowQPtekn0YYKBO3BohTd939AZzusWx6jUxDumGGFapluXiZJT0PH2qMxJ8qKNN
	JT6hjijdafoTyklPOvxeYuUnTfS3wJzsO4oBanROnvyFCfd2vCYbzVGuA/gn6UQRQ8k3UhwcNMX
	8fkP0RD9aXGJDJV0+nOUVXH7V4HGuH6Y7osfFevK4gMKzOMTVaiFaHy2ubovD/lXIldpprDXIhw
	++EounVfacox6wsEY1z7RbeCtGdLWqbT01eNI4iUz0jbvVa3jFdt94RpIrfFftBB70NUCC7KNl/
	4iGG/cKaGjSgLnVl13lY0akiUOMEpRgpDiZGbEv1kE0o=
X-Received: by 2002:a17:90b:4c0d:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b86f596c33mr3046269a91.13.1796825710805;
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc864949sm1799680b3a.50.2026.12.09.06.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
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
Date: Wed,  9 Dec 2026 22:15:02 +0800
Message-Id: <20261209141502.31465-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axcKiLF-Cu8Sm3Aj@SMW015318>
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

On 2026/12/08 03:35, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:48:05AM +0800, Yiwei Lin wrote:
> > On 2026/12/08 01:30, Frank Li wrote:
> >
> > > On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
> > >
> > > Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
> > >
> > > >
> > > > pm_runtime_get_sync() increments the usage counter even when it fails,
> > > > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > > > instead, which leaves the counter unchanged on failure.
> > > >
> > > > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > > > ---
> > >
> > > APIs pm_runtime_get_sync() should be removed after convert all. Can you
> > > grep all for each subsystem to fix all instead fix one by one?
> > >
> >
> > Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
> > without proper error handling(leaking the reference).
> >
> > While replacing all calls to `pm_runtime_get_sync()` with
> > `pm_runtime_resume_and_get()` is a viable option, it would result in a many
> > commits. Would you recommend applying these fixes on a subsystem-by-subsystem
> > basis?
>
> One patch for one subsystem. at lease for one pattern.
>
> like this patch change.
>
> Some driver use
>
> if (pm_runtime_get_sync())
> 	pm_runtime_put_noidle();
>
> Use another patch to simple codes with pm_runtime_resume_and_get().
>
> you may find other pattern, just group it and fix all.
>
> Frank
>

This patch is now patch 1 of the spi series, please ignore this one:
https://lore.kernel.org/all/20261209134249.28957-1-s921975628@gmail.com/

I didn't convert all pm_runtime_get_sync() callers. Some ignore the
return value and put unconditionally later, so pm_runtime_get_sync() is
what keeps the usage counter balanced there. I only converted the ones
I think are worth changing.

> > If you prefer this approach, I can follow up with the corresponding changes.
> >
> > > Frank
> > >
> > > > Found with a Coccinelle script that checks runtime PM get/put balance on
> > > > error paths. The patch was prepared with the help of an AI coding
> > > > assistant (Claude).
> > > >
> > > >  drivers/spi/spi-nxp-fspi.c | 2 +-
> > > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > > > index 66cb58f95fdb1..814b4feefc8e6 100644
> > > > --- a/drivers/spi/spi-nxp-fspi.c
> > > > +++ b/drivers/spi/spi-nxp-fspi.c
> > > > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> > > >
> > > >         guard(mutex)(&f->lock);
> > > >
> > > > -       err = pm_runtime_get_sync(f->dev);
> > > > +       err = pm_runtime_resume_and_get(f->dev);
> > > >         if (err < 0) {
> > > >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> > > >                 return err;
> > > > --
> > > > 2.34.1
> > > >
> > > >
