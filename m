Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093857;
	b=T556IFVge7lqEEJIozKklL1f6utTLkKO6EYd6cyFbsGo382XRrH2B6cMOQ5h+YM5X6qR
	 M6sGrwb7jExoIIJBrB7uO97wR+gi/OY2rOo78h/MiMPkOCAuOCjATH2r1NRZhracCHALQ
	 Ulql84wlOxkpBet+q0XMXzX18SWALJt1fxStm6ZpT1UJRlsv5ytMj9iRE2e4fXmSj3qoH
	 65QiCYv9adip+48a1hnwsq9fCHVTJ+MQ2CJCRzaxQ3KuEeuUPt0CPGZvDC6niz84gVFwx
	 XOwt0nmgnOb3QQ8a8YNUIg8aGUpz+GW36g/Rvi9oltkPUmyf4Ybc6vzB+fhoTSIzc2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
	b=oJzH7JpLT3Ze4y75YjkBYds95J25qmURal+l2UGPq5RIZpgTDbHm1N5Ohv7mI0+dMCza
	 XirDcrsZirsqd96T+rbI7PdMvZV++rWCIaKgWv3BD21PsC6lOIsilip2w5DjUH8uoqOwY
	 Ovt/VhCQYmsV36mIYqkkR7+uNaoAV5fuXhP7axyPDqYBvTC05S1nEOIwIB8RPSeCsW8q+
	 2tnJPhOUqgRCqJllWv0cBw1zX5N0eAC46HU31lrpvVcqvc8SsvwADQTuB6a1y9TcSQxdC
	 lw5Kof85NDiJAGraOYPYVgBw6KGiee7YqFHVBwlSH8Yn+U4GonM2o9sq6ySKooYWcVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RV8/It41";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9E0606A320
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 02:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9E0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV8/It41
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1801947266b.2
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 18:57:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093855; cv=none;
        d=google.com; s=arc-20260327;
        b=Hv7Jat+yzv1YNaeG2NKYPkiWz7nzWfmqdnkYY3a7M4aJkP2RcnlcVm9sTukvYYu0wL
         b248UVlEcbKiFedUPIJQ3iN6WTyqK+WI9HztAqUeqQvxldKiFzgnlBMggpgZm9nQ43U7
         zG8Drdclfn0oSoH4Vw89+WiKmYT+4lBIkdNRIM6r7ln4HPDgr+BzpX5FzKFT6211nfVZ
         KErqqEWyo3iBOJj3O9VUMLE/iH6aW0rAU/0dri80nTg5faXh4CP+MmTiLsUnjc+rt3Xq
         XXXgiDqI+3k07qi4XY5YZTij9ShzaDWruwnPgVgxGZ6IRQoCkCI3DkT4hudfytDJA9Hb
         I+ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        fh=8vScO19Mp7VLU9WWmDEax7Fiz5p4dUTnfYj0zLIsveU=;
        b=Ya1KcKBFfVeREtE80LEVY0LUZbo05q360cIlGWS+Z9dPotBYSEzKKoIhWTF1lrpIor
         MaU6hPBXnIFlMdAfbVJqr6aArxLTWsZMJ5qGrhV0qGCBY5oE7Nhu6iYAVn2125rX/G4Y
         HQFDTuL8pXKIw4GUDwC44DhfsJANZ34NjGsyTjqWbwQvyVFT3cCCfD0ZJpmaXgYFQ6wt
         vUwhXKpwb+bk7OScWsm14Kvgyg0KJduZCgQjBwGFwnOFh5OTELJMrY63DAfQW6DGxr2F
         76PHx8Maa0y1i0DRw1EH7o4cUE3PfojJShU96I9lLaaRu0P4TK/aKhEQ/EbdF6Twz/1U
         lotw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093855; x=1796698655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=RV8/It41twK5VO2IJpWrdRNhRzBs7Gjw9Ea14wKP9flBePZtHmborHV2dvM/Ozw3wr
         sJ31IUqRLw38c8GzKDmrMtZJqiZs0FlXusi8SmaVGi/xcHyVfmem9tPmHzDzZrIG4xNr
         bmWGMMfYRWaTjUL/HuXVgdtcLWrfGhoyl0Xtmf7+OX5fWg68WfuhCu+ESrJgRr6hxyRL
         kGfPlPJvcL7tZzKWXZ5krbyVS3r9Ek7WegD6Q5jNTXyd9qeDTe3havBW9+CnUXd36GCv
         dU/hGZBF3nEwZnLpx4tNxIo+JhqKi4RSIIL6eeVnz8xCS1M9JriqcbxJ0f5FZgAa//20
         Sw9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093855; x=1796698655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=hbT3/Nc1BDg/2QCr/dVj0aL2Y/ThqNVvlNk26/O1sDG1GDq07XN7o5oY6HV7XfSMfd
         5jb/3evQmuRNRsEoe2untyUPpEGT8Z4gjxKuYQh9PZJo8cGqs9Dqyvfx95IP4RWqVc16
         +2qvQkoyQJLTNZ1y19lTSxCeSxMkKbJlOsVwqGIlRItnBswc63QXSVcYQ+kdPjn6k6QC
         GKWEs3wN1uIpmWUJFFgNyR1zk0EyKNqy26pW22VtexOkuHQEKBEXeQmcgWyYv7TMTwjg
         8EJpUxqx/QpDRUIgO7sBIXvdMNxkOx4Nqija0DNv4QuZ1XUfR0xZh5nBngqSVNbyVnSE
         7aVg==
X-Forwarded-Encrypted: i=1; AL+hErGywj6fND19lCfFNKrmhOc/Mgvqmw8VSNI/dzbJHIsJY+IoFszxK970+NSPSW0zk/6z6w/lP1foHT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PeKGdRbDmlJXUIszw3ku3BgcMm6fztKSksJ/0715pRedFYhox
	MG128ADnHjxXY04Ry4sYN05D77pASMwDJeHRlatxIkpBNx62yijYs9kgt2PMUbaHlayK1tzkq5u
	iO/g2RnxMumwXut3wZJKj0unriRBsAH8=
X-Gm-Gg: AZFdTZepEQ+gORH2svXIVJVEedCChMbFjMf8cCcjCq7dMfppiC4AuVI618XnDDPgiiy
	fLozQa2vw3vql66Ku1o5C0Q6SBnnW11EDUG78bNq9LjWu/yO5vB8VE8YyCkT8+GMz+xrTZo66A1
	9fPxfSYaW6QLe8mF6MDhidHKvmVTpN2qNyiiHCjfa2wIx0H02Mq8S94oV036SbX9xkR5TyC14k8
	CQrY1ooakWU4dY2CNmjF52LeoSg11CS5CiiOd7u+dpvU9LuP7ggvRMYYAlQDGZmlJhbmw2Y0XQ/
	yZ7MTzmaQIZGZpVgDWZoR57O/3ohq5qDWlKObETSkhj9JM2CLMiDFPGvz5EnuW5Pw/0tiwC+cKP
	ftkq/v9ToRQtgSG7Q9Ful19Eb3atq81uV+oYxGGEfdLPsz4c5Sl4RJmT7Jw==
X-Received: by 2002:a17:907:9341:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c521b7a6537mr285565766b.4.1796093855299; Mon, 30 Nov 2026
 18:57:35 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>
 <20261130-rocket-broken-44afed17c091@spud>
In-Reply-To: <20261130-rocket-broken-44afed17c091@spud>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 1 Dec 2026 10:57:22 +0800
X-Gm-Features: Aa3M54oahehobbM4jpgygTqTpiWmC_B693QoBa2VOQrIT_g99urlSMtEINBqP3Y
Message-ID: <CAMpQs4L-MO==Dh0PWx6MOO5xfNqU+KYAKXDYDVhD4dXAccQhLA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: loongson,ls2k-spi: Document
 loongson,ls2k0300-spi compatible
To: Conor Dooley <conor@kernel.org>
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, Huacai Chen <chenhuacai@loongson.cn>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>, Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org, 
	Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor:

On Tue, Dec 1, 2026 at 1:53=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 10:33:00AM +0800, Binbin Zhou wrote:
> > The SPI flash controller on Loongson-2K0300 shares the same register
> > layout and functionality as the one on Loongson-2K1000. Add a dedicated
> > compatible string `loongson,ls2k0300-spi` with
> > `loongson,ls2k1000-spi` as fallback to allow proper DT binding.
> >
>
> > Also add an optional interrupts property, now that the driver supports
> > interrupt-driven transfers in addition to polling.
>
> Driver has no relevance to whether or not the hardware can do it, so the
> explanation should use that as a basis.
>
> I assume 2k1000, 2k0500 and 2k0300 all support interrupts?

Yes, the SPI controller hardware on all three SoCs (2K1000, 2K0500, and
2K0300) support interrupts.

Actually, adding `interrupts` is something that was missed in the
series (commit bb8651fab896[1]). Would you prefer that I split the `interru=
pts`
addition into a separate patch in v3, and reword the commit messages based
on the hardware capabilities?

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git/commit=
/?h=3Dfor-next&id=3D46764ef4de201e0de647bfa35f018d30fd80d3f0
>
>
> Cheers,
> Conor.
>
> >
> > Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> > ---
> >  Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.ya=
ml b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > index de9d32feadf5..8a36dbece788 100644
> > --- a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > +++ b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > @@ -19,6 +19,7 @@ properties:
> >            - loongson,ls2k1000-spi
> >        - items:
> >            - enum:
> > +              - loongson,ls2k0300-spi
> >                - loongson,ls2k0500-spi
> >            - const: loongson,ls2k1000-spi
> >
> > @@ -28,6 +29,9 @@ properties:
> >    clocks:
> >      maxItems: 1
> >
> > +  interrupts:
> > +    maxItems: 1
> > +
> >  required:
> >    - compatible
> >    - reg
> > --
> > 2.52.0
> >
> >

--=20
Thanks.
Binbin
