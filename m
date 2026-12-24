Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798091368;
	b=JsR5JwGWMg+5VlnePirZ1QcozAGEgKHALCIKa+85u/9NiHiy3vafy2FwcJ0tjpO9oD/3
	 zzoZVKR2n3u83W9uQBNT/uAdUN8JuH1aBV6hgkNqYofbeeEpZO6j4ITBvTOazQhdz2xtv
	 SYG9vOK3P7KiVWl4UPd/At8ftDxIC3p8hKyqkoR6lpuDoJCUFUMDdB9KoBLGhxugv9kI4
	 LAFD/l5e685rpP0tiWiQn6tUkq30i7AWgQO/9Xb4jy7VTaFK0ovIZDZgk0rN+97zxVL+B
	 v8KAlE+CZpKt7Y2ZGOsU+oZ6AnpY54RfAtKpEo270/6fYjh9bf2OwbnZTLOOXxEGlEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
	b=gdUDBjoF4YiwqVcKm9GOS57DeWcId/yYICwl1uoaC/leJJtmGhXX2uNGY/o6j7zLpBjv
	 rx1kOAhsv8+fGfw1hojpHt3xjwvSG0ILDydNIKt1BGYsJcJ0L+UB31SNih4zLc3fgj56P
	 UXBFrWB+uVffBhLhAS1SPgAdC5TJkrh5h/xPCM76WUoKF7bIEaBZUZmnsTJQWUoKwnDhW
	 GyvNzkeU17r0VywHl+Dx/p/CDZgRHWbCLi93ca5u9Uvy0vLhjeG7yWX/8rb1XZcwYenx8
	 DQ6GL/FEtsso4aPxBlmCDzffuo8Pef3CjkkwbyaWMSLbAApbposMkhNV+LTqFoq82qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=k-tech.co.jp;
	spf=pass smtp.mailfrom=k-tech.co.jp;
	dkim=pass header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=cMuLPRwk;
	arc=fail smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591D0606A31A
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 05:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=cMuLPRwk
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c56afafd76so2265683e87.0
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 21:49:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798091366; cv=none;
        d=google.com; s=arc-20260327;
        b=APLOWyzq8p4feERX3aO9JIffs5l/ZJ+RsM8HiX6IS0RDUk3oqssyg3JKfQb01SIGku
         n+0RW22sFmi5M3iQzyB9SuIhbZ52XdjO97QFYsD7Xp3UCQplhzUoLMXXltmFy4/By/e8
         cjy1SqjwkepdRWWISmjgNpw/wUtVIH27kiYbC3zncUBP5fMF1FdeQ1xBPvLSSqNT8W7R
         tVSC6vX5CipYHG4HnWyiw66OgN+riaxYA3j1aX5EmjkGhQtEu1WQZhHWbZcWT+g7QFnQ
         lNgP8Fu3ahXeqkoTGFxW0gHAEm1v50ajLAegXOaysXE1yaBoWoUbs84Wq8NUQuGutSNi
         Qqlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        fh=//DPnNfN7ebpsi8ldIMdjGb3SYZy2l5sQOhc+E+Bem0=;
        b=DHgB3SzcajPNHyMdvuHDKJ6OMqkh4KI+OHz0PYFK5UJUfBiKRx/Y2Zbn/jzXUQ4p6w
         +Vbk0m9pkLRU1AAUZJq3VzZ5akVvbMWZTOPmNXZvpI2eMklMvfhfG0gSeCdjIvNFWA7B
         IlIYJhleaW3yre+xwKOV6iNbflU9IEaeA2AVvvIBSM5AwuWDAW3MbIAWL2hRlzxpz8UI
         2NFH6Fp1cja4k9q1wfWbYeCDz2undxSuz/y7Nfh5Y5JcAZAzmizjCZa7D7jmnpZleJgo
         VDEiLG/A9nC8ofGSu32YC1KIFY2fdcWl+5UF2pUVISlKwHTu0wo6YjhYe90nQYP5RMt2
         3qNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798091366; x=1798696166; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=cMuLPRwk/38cj7CZrv4+mLzQdngpbc7aPst5r0a8+Ds2noNQQ5k0sTLjjisMznsTJA
         0JjRonDjS3fPvKWkeV2zBaLSAWdK9FQpvAzISzIaMEkd1iqvu8OVyNMHG/LCq/uE2rsd
         8Wv/5mMJuCMYJTIXpw4yLZBUe7z5eyYSjKaMVe6HayvWVM3z/jEJSqfkA7WyWI7W4u/W
         n/L0lH3kUXuxI04n1qJU2dPFsHes343Z4uxsep4+HiO7nhrhf0Yn5VESUagnRi4/iV8N
         lhlpGud5Lh5xsrZWJMa3n+Ue/1YlB1PFAElNhzV2jexeiCe9K2bkpe/mzkUTupFNodHT
         JcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091366; x=1798696166;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=gQbUM5JjzoIxnGSZNOaVj9FOGdkg3AeOyBswOynlNLzEymvHeFFl3aB4Ea5rIzWg4A
         vAtqrTIsian/Loe5a9r4WYmGGON9jOJ3NUEqOStq7FtP4Lbd5lrng64Cb4rQcqGny4lK
         gE6HdKmlGB4ed7bnNZEQ2Ax4qo4QvOGURnml9fQnsWcYCUKsqf3OFTG8+fjCkGQ0ncC1
         VaAaWJdNKSKuPIwoPhw5InLsJBuJX2yt1zI51yVT9ip/Fih86hvg6zmSRZlwXLQxZe2G
         AnallMBFSjdwyXdF/HPEOIt1IaLs3Q0KAsdYsNqWR8wQmJugPylX+9U2JpNiGkNKA2KS
         lXtw==
X-Forwarded-Encrypted: i=1; AL+hErHlwvOUQbyeOCWkiR+4lmS4seGCW/nRaM4Lms/C1lblLR3SBRdQqrLBNMbzaEfmo2eK+gHZDvkyuAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvcUk9sr/QFVz8GVgpeOtfnhPg/tkvne7kaxilbkv+6jfBNF+i
	sWPJEWrD9THm3HUf7W8fmTnlXbZW85kctV3bAOCDdkwlQtvtIxbJ4ZU2nJYIR+ZSMOzEBds3jxl
	MgfLhRjrsUzJS4yIFqltENFlG2I6kx57Vx3YL3oRKqg==
X-Gm-Gg: AZFdTZeQbe68tTyTg4cmWbz0qxb+khIXEzkhttAC8tv5oEtjN/s7BNxZrK9HFuEmj5K
	5wnilxAAXnFaMvuWbSGg1vUwFaKwqyKHx1t5pBtDdKZ0ZM9hyUZx9RC/7XnLluy1cJFT3N9A5Yq
	4fhDMZWCk5O8MvEXarmZRNKwKSTg8P1H1C8KnacnhMXH/kD29kANXy0/427hwrP9h7rAB8oN09P
	eQ70kcVYL+Xd0puEGWsTAyrQvbNcQBvxeV+HojS8xnc93cHLP9g6uk2UCim+l3XiPL6BlA1O8sh
	dFZ7q6QKAYwq1GU3RXgWPbAc/ca86wlS6rWk/B2d8zXB4l0QbWoVmQkGJxd+ho/aV4blR19zWLe
	Tq6guvNFPt0zxALoCaR23zFhUuJMXKzz1t5XMpgTLcUAq/p+k514u5QgeHpyp/prD0odQ/Ph3/a
	nkWoNaBSFk9nd1E4U=
X-Received: by 2002:a05:6512:6d4:b0:5c5:ac4c:81bc with SMTP id
 2adb3069b0e04-5c5ac4c83a5mr1505359e87.11.1798091366135; Wed, 23 Dec 2026
 21:49:26 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051718.108597-1-goto@k-tech.co.jp>
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
From: Yuichiro Goto <goto@k-tech.co.jp>
Date: Thu, 24 Dec 2026 14:49:14 +0900
X-Gm-Features: Aa3M54osyr3OgkpKtRgodMyNqjicraQ1D_I4cX0ScmgbItHfvL5E_t7KDcPr7VY
Message-ID: <CAFn2DuEzcppFfNujJz+VyGkoPLiVRy6QAFW5gVP6KQ-tsiD=tw@mail.gmail.com>
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Christian Gmeiner <christian.gmeiner@gmail.com>, linux-spi@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 2:17 PM Yuichiro Goto <goto@k-tech.co.jp> wrote:
> Disable the interrupts when the transfer times out.

The review from sashiko-bot is right: on SMP the handler may still be
running when the timeout path returns, and it can also re-enable the
interrupts. I will send a v2 that uses disable_irq()/enable_irq() around
the cleanup.

Please do not apply this version.

Kind regards,
Yuichiro Goto
