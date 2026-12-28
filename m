Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451552;
	b=cWePEFLqumk3EnBBxzeym8GRwpd+HSqoC9tV7Wz+qrIM7y6EBQvEIu4uN5L4eGKU/Pgg
	 Yo07n75jnd+8wadJA7yqiOLHZ97yNnoYRxpQBak9BnJFeJCl5I29ZwuaeL8UrDKRYrB8q
	 K6tKx8qM0CsLTyF/bu4F6Md8U2UYuEBX9SjoESgbgsKd088K4Iz1WyrGK3D6apzQv9fiX
	 aMBCxEGJynRgcm9XS3vFA8UaUkAxhJCoKLMq8vU53E93fpqLM/RY84VvQHVdCALBgnQuG
	 U+oz5/hE6GZPUfuOaHuboHHJa75xWySlV0wKywNM4roYABXk7HW78meMZrtta6VyU3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
	b=JdaqiGf+/qC/rXN7bsmhdf2hiBB71mDqECLjH2dWAbrCRBuj8HLPdApiaqiXsnRXNXkX
	 PJMoo3QKfib2tLNBAf27qzwGh6/k/2pMyPkbhAFcVGiAHYe/ze3m60kfKcDFFR2AO/79+
	 vAqTGa6gRuO0N0Lhpdw9DAFvnJuLtdlEOSXNVE+POY0gU/dXs0qbzITTdw/IfkBkwdfs4
	 6HgvNQL2J/KhHa28xAwOf5xoUeS1/Im0m76ItWQqtm67pISspq5eh5iZg/4NztWLBurG/
	 1+Qs+AhBoAyUYXJwsTXIzGPdkrelCphg6onDB2vjaWggMqtM/WCSeSH7XmlkR9Ebmdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teepydvk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F9606A31F
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 09:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teepydvk
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866c0001811so1644866a34.3
        for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 01:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798451551; cv=none;
        d=google.com; s=arc-20260327;
        b=cm5dM0KSo+5lMM9KZfzFRAjuu6Iaw2nV9DOr6rllAUSjXd47jKfXTWnfsui3XgvQCN
         t9EefgOg0ivxPVuaQSEbtFhemxd72vRzN43igWfh1iUcla6CNQTOo4gBBtWPgZdCPTwn
         Tu/q/+ci+3nx36/JXdkPxIXfoFv9SOGlOZZCF4Sexve6VTaRiuODqH6BtTJT3J8/RWFX
         ed5Ob1Ots+/ahSqamg4qcrlPhBi8JvK4SUJp4TbToiuGO1KWSjEV01qAd9fVYBzEY7Ep
         p4+kFBar7KI/7H6al0+z3bzEOy31nQgiEMkyUizU3G21mgkFzmbtLEXbE1T9XyS5wMpe
         o9RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        fh=YCi/qVuKTQr3EVgYbVyQlCb44YnETHSUUKL1GHQG3gY=;
        b=bFunz6mrsRYCcI72IU2tVVPFVuISSyVpr/ynzbFvSu2KDIUPDS5w7fJKLhDTqQ2teR
         paDd13XYD37nkPF2bigGzcP+6M0xvyxk4kNh842jtbLeXlhxkpXw1ztxxUcF00Jpw8yC
         MAJy78h42sP5cYufX1DvskHh/1bfpsesZ4y9Fz0tc0CIrzedS95ALt65kKjAo7FqtTr4
         XdpZP1eoDbIAd3Hk6uDWwPiHRj3D6gIlEiI/We/WcWPbhK9jc945zHCRAeRcKUrRjtmR
         RF+ZWXyF0L8u6mwMStSrzspiy/0djLvCmDJ4qFCcuLLojJ78z6YwADLACfa/TIkEIQ9y
         HOwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798451551; x=1799056351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        b=teepydvkZg4OqG/BGzEz0W8Wt1+mW4NbsHnUv0fLdS2GtFkUBrJt744RDEtGEjnBl0
         Y8AD2nPGXTXJfThwKIddkZM/HuUKxeGmhoWDEn1fkORBbXyoAp482RWJkGM1Yak6qDuV
         WHyzQPGq35Fg2N8Dn6hkLeQShub3rbe54SGZ7CbiTXa0Wq0kzAkQ5G/hlBmzC8dhVGwW
         1QWKgDVy99ZIWFQtLwh/n3FW4vwgp+J+hfrD4WlyZyNLmCMNy8FpNMT9j11uO4RSBgRp
         iAPe+LbbzV+VgFTnDu0VT8/rdbuHRVla0X85b4PgRTnYwTMv+bv6QhdGOQUeVcbVBsM7
         eAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451551; x=1799056351;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        b=GLSEOtWFtMgysdENtqDNVemQPXi3AUdqoAnUbaGDy+b2xz6iNgJVqN7GKujRyxjeo6
         9x9x6KAD0hfQrBHdKc8PAsvK+dzdiiUlxhs3Q5CZSo6bcUMYNhOX55ekc8iyrIME+rKC
         W24wFEBj5IxRVBN4pPLqJm/4addM4fCEUYC0CICcz61AuMkGM5YvbusYJjfYx6vB7iOV
         YxHwyrcsYbZ9MPUT5jQUwcdj6JFyJGylgOuT8+zowxcfs3ixZeoHNUqisGCBNJA8AJVr
         UC1wfWSQx1lbdoyQCCXlc2a1gTTAvIsqrYGhHm2TbiMmUCVLKs9qMwuCrFBkdZpm9cat
         e9AA==
X-Forwarded-Encrypted: i=1; AL+hErErl8Tv4rKFPtjViC1yiHHrcyOadHkyG0ib19svTWh9BK1ylHQIeLj/6LOYUsKOdMyiuTHmFKKJTp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3fs2Nw9FYqOt+nfK2iZ9rKHUfcmhmCGXQldOEYxK0KtMZqNfe
	TrC/i6xh+oK8yX27x5JL14DwsoSwxtpW3TjxZ+iHdYJ8Ls3n8fU0xsFIBe/GRkyLtdhTmzXE1EE
	TafNBYAKkSD4auhvabFmFBburGBGMJGg=
X-Gm-Gg: AZFdTZedjQdjoXyk19a6WnVtvbTyKkzXgbzu8H2Ys6Dqs09xldsVn4SHn27/uwcySa7
	4x9o0k1WS2KzIR1YgNMQzxVDUOpqL0rL0qiIT4DeNL83T8ayrKfZq9QS5u5SHUQKMgBQ8xrj/7a
	geuTSzjhQwiqT2xvB8kqiOpIq60eILUjrFTjHfknaAVnpUxBcySzlbn7Uh13/Ip5KsU8sDmKG93
	vbvweE0bEda29AqNZzdWgv+q3eMheJpb0lk25BtxbTRDjABHPydmLWMKmo3dUcVyNTt7Tn9zm6C
	JLrIA/NCkLDkmgVdCNI6sjVWw2pnDVYKxIvGHNqcrgguHbRIqi3tp3FezfFT1hmL8HwxR8MT3sa
	del3IzFE4Y+p2cQ90T9bOmF0N+BvRQx0zWT2vNVbNUwusFEmvA74cWZ33mQ==
X-Received: by 2002:a05:6808:c211:b0:594:17d:e9b3 with SMTP id
 5614622812f47-594017e254emr1969319b6e.5.1798451550684; Mon, 28 Dec 2026
 01:52:30 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com> <179805939926.962067.7228703610746560116.b4-review@b4>
In-Reply-To: <179805939926.962067.7228703610746560116.b4-review@b4>
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
Date: Mon, 28 Dec 2026 15:22:18 +0530
X-Gm-Features: Aa3M54qIINM9YNQsklkBlmxQa6XMnCEX5jgX1yZE8JNt2saruVKi8hgUtaW3Oy8
Message-ID: <CAHjiWjLBHqNgUCX+OihW63SZvSY+UmfrEPYsirn7D3wGie6NRw@mail.gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap offs
To: Mark Brown <broonie@kernel.org>
Cc: lorenzo@kernel.org, ray.liu@airoha.com, mikhail.kshevet@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-spi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 02:26, Mark Brown <broonie@kernel.org> wrote:
>
> > +     /* offs may carry the plane select bit, keep only the column */
> > +     offs &= ~desc->info.offset;
>
> Does this work with SPINAND_HAS_READ_PLANE_SELECT_BIT?
> REG_SPI_NFI_RD_CTL3 still gets written with just plain offset.
>
> [...]
> Similarly with SPINAND_HAS_PROG_PLANE_SELECT_BIT.

Yes. The plane bit reaches the controller through desc->info.offset,
not through offs. spinand_create_dirmap() sets

    info.offset = plane << fls(nand->memorg.pagesize);

for every plane's descriptors, whether or not the chip has
SPINAND_HAS_{READ,PROG}_PLANE_SELECT_BIT, and this driver already
writes that value to RD_CTL3/PG_CTL2.

The driver never sends offs to the hardware, it only uses it as an
index/length into txrx_buf. The flags just make the core OR the same
plane bit into offs as well, and that duplicate is what overflows the
buffer. The patch removes only that bit, so what the controller is
programmed with is unchanged.
