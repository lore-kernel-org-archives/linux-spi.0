Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946659;
	b=ABj18xNA3U+Nr4fVcwCCXjQq/X64zGcyYYSa6x4uPPPoOJVwN51eFo6oRxYT/lM/397B
	 4RF/jU7nMSXV7myytByiA8VVAYngP26zSVPl65V7A0Z7kOb/Mx6tRd1RybIhdRw+5NEBC
	 nr4qFFXQ/ygn65l3j+YwPegSL68iYAHXeRg5+TscAoztxW3A2KaUg9f8cS+G8GHBTV+DR
	 6CYvZKDkZLZGpC2N+lBhm+tyQVa9/0+SI+2Reg64jyKxJ4vAqjDhKh4mE8a81DLEtDIfk
	 zroNehbhSrCyO3Fe5Q1C6DtlFwQRLIJwzAl/NnrdDQjeVwHEZBSx9GZSNCMzSB5XzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946659;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=;
	b=A0Gl4Y5Ecf+dlXDRo0gHAfJHe7GFUpPxP1XJogpxbovQwZ2YmHpb/kAOcWMy0bBs6ep5
	 c3Bhp11Vop9Qr1mNyajfVrIzYcNsTb32VuKE7cRb9nUUd+QxZL++GPdGkSiLrscelez3v
	 wmmSf5JOqOhe4PQAGilAHByHm2QSaJsPOu6sFPt7ArFwbcSZDalOYbhIiAC9dGEvyFcTJ
	 3xp0UKp1g8l3I9W+F/u5XF3u9MkLFciWYFj7OsPTnrlf3wpvtJpxY/bCkcxoAEaraz+bW
	 AgnhboU+QI7zNBZmchPveJRdoMfFOR3gwfukurl0RC/hJqsv/+2gDdOb7qtOVHq0T8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAACB606A31D
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 23:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAACB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8631e07b756so239760a34.3
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 15:50:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946658; x=1797551458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=;
        b=bEpP1S29WLUXSPTf/OTe9OEJMhcppUzaoR+PJXqzYIOzxvQfSN7MxQjnm2Ujxc6Hi1
         16Sp0zG3uhGPcAXGcWWG5ob9DIjk1erV7bUSfeLLx5PC6muGB9WoX9ZDuXAhZ17xThHN
         6TrZu6nO0Z/Q9v0HOMgVOAvyd1oX1MutqfZhIOYEeHF3+raG6nAGeLKiAp2GCxvFelfl
         SdWrEE7WuDsaDuXPTKgspyZvwSe4AZGJQrMtbqcrrKnHUXh1TqFes1dXAx7iI1KDaFcJ
         5/y6XVkbEWDloVVEPb7yrySW/tvGzM5DXTjDVOCl6bhd7QJdE4Ur9FmgIE8O+YL/kIRy
         Cnbg==
X-Forwarded-Encrypted: i=1; AL+hErGfOAiq4Igf/0SDHTFdGXMon09GR+z48HSBZ4DIhZH4i6SHvTgZqa8mLQeT4URPiqI8vpto72Gw+bA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pfv1V8oSDWp/W51Rx3u8OtJn4L1Xi5c8QK3p0a1w/EDK86SuQ
	gzs3ZRxALzR4ZG1iydOe9FtK8LpBrxC2HfhnX64GPTjyxvyzFUpd8N9U9jk/CPtk+Q==
X-Gm-Gg: AZFdTZetJYvfMSnJI87Ov/r/9HuvVxodgIsbE3NijMuaAxRAmo9jPidA7JSkHYhUoTh
	A6jUB3ItWRLYCvtJZARMcOwFbWS4x69nKo0hQv50rU4NesWEZk9b6IahI7cS2SwGR/zo5JG02js
	4hdnPCD04cVMZpQd/LDeZbkwysWNiEXkCB6PlMl9tTtX/rsyo3JbHLfrgvWv0Ec79EZBxSJo4Fk
	QVbpRpRA+sljgh6fvGIZMkyWKv4Nmmp8cB0wuayEwGGzhosXETmcC2qVVRwhZ3TBNph8j8fw261
	nF0B1mQg/YIFJvAo49G8LUK7WEv9OPghq0iGhfuwp0FGhCnLVCepyTIbbqYH5WaA4cRKb9y310K
	sqwmF1CcDia0LsgDyvxRQ9KPV5cMq6PHC/LDIdj6X48VY7mZ9jycjGMIm4AtcbYj5pWhf9RcN/K
	M1oMxzpUTyIBI8zsN8O0WyBX/O9mht6WVxQi2m5c7ran8JWEcCzNisO5XICmAk3xoRiGGKEGFg7
	Lok7Li4T1b88DBOrEA2TqBhUG7+c5/sO+WAiICJPzVhooRwjONk3eilyOfoQkIs3XiXWNsey8K3
	uhpVfxnCHwXh8ophz+77UGaxRSEPxaZVkrIGqxzSc2sFRvF3qZaBbyVxj78Z07j3icREH2rskMV
	6PMVYqLmtjm5hgPxAp4KIOZ9D8AIygNZETMoM9MGp/tAj+Q==
X-Received: by 2002:a05:6830:314b:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8645bab7666mr1345956a34.0.1796946657939;
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com. [209.85.210.49])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db27c97sm352555a34.9.2026.12.10.15.50.57
        for <linux-spi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b090e3c3so242295a34.2
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 15:50:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGozkaCHcqVmRMSWRBUrsG/l6kRpiF6sT17pZZ4g7KaOiO4i+lmUfNF9BBklhEcf6cmudInF5w8AV0=@vger.kernel.org
X-Received: by 2002:a05:6830:348a:b0:864:3d56:9f46 with SMTP id
 46e09a7af769-8645be14866mr1363562a34.3.1796946656894; Thu, 10 Dec 2026
 15:50:56 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210153108.27122-1-fourdollars@debian.org> <axrJ5V4zJWyArDjZ@ashevche-desk.local>
In-Reply-To: <axrJ5V4zJWyArDjZ@ashevche-desk.local>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Fri, 11 Dec 2026 07:50:42 +0800
X-Gmail-Original-Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
X-Gm-Features: Aa3M54owrsYEOEogm9Qa4ZwVksTB35RWxlLxdydSKrYeNnlWg-c_M03Qzgi3AyE
Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: rename local status variable to ret
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:49=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:31:08PM +0800, Shih-Yuan Lee wrote:
> > Rename the return value variable from 'status' to 'ret' in
> > pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
> > conform to standard Linux kernel coding conventions. While touching
> > those lines, join the wrapped request_irq() call onto a single line and
> > simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().
> >
> > Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
> > ---
> > Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
> > overhaul, and LPSS restore for MacBook8,1") and rebased onto
> > spi/for-next so this standalone cleanup can be applied independently.
>
> This confuses me. Mark can apply the first patch in that series
> separately. Do you have any changelog from that and this one?

Sorry for the confusion and the duplicate submission. There are no code
changes compared to [PATCH v18 1/6] -- the diff is identical.

After sending v18, I noticed a few PM/IRQ issues in patches 2, 3, and 5
that need reworking, so I mistakenly thought splitting out patch 1 first
would reduce churn. Please ignore this standalone copy.

>
> Note, it's assumed that your series (or individual patch) are made agains=
t
> spi/for-next to begin with.

Understood, thanks for the reminder. I will base future SPI submissions
directly on spi/for-next.

Best regards,
Shih-Yuan Lee
