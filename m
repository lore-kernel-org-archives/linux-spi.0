Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883491;
	b=1+KyPAJmwJvdr9rusP0mKbEy2HF8hhZs3dRoe2fnUjFLQzRmnF0So4E71f46Y0e0aDyT
	 PlBOG4fZ31uXMRdgNEc5ku6uYF98Vtr4WDUD/kBLO3y0VycqON1/ghfSDRm0eKJNTa+zo
	 ct/PQT4JzMy56IsTZL11mCvGKJ3E5vRe97rk45uCMGo35aG71eUImC3aLHcJvV2M21qNk
	 0i562RJoj9t8K+WHfmXxcqMOPcPJjWjYCGkyLZGnvQ+HN98OOFBHz1P8B30AJ3/S59aYO
	 m93Pv9z+BSQvFbyfr6jolwKmZFg/ohPjaWzEU6XMajhu0Wu/nRPA66RZfwltaCtbqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
	b=e2LzUobG91/o/F6OWHMh4Hn09ovqBmBYPClAq+mMqeH0jYdc3sL0h+7v7wBxfyUOPeRR
	 lIMQiO4KthCsxWxgQk/g2a7QhYQQHdnYXfQKI9Pw+t2lehaEdYj+paqlrgElTmHb+D3dI
	 MMOzTXzc4iKYUrpTRn+9wcpXrfHMnxRocu2W78RyonOwlHhlo/plnRrSARbH+gJi4G50R
	 zKmO4lNzkjl5iX62nLQ5TgYdKKx2GFAczBA1rNi7dMW5neZ3pTIBhxHTGClcHJbmUqVSc
	 feZcU+kGo6HcJNbZTWbbxwdf5pvVEI4ahecJrdAG1u8P8t6iyJDguVu/bjGjZ8HfeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlqaOcS;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB33606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlqaOcS
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1182391a91.2
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883491; x=1797488291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=bBlqaOcSZWLFRdPks8CdN73YlJmKzUXUxfVk95Uk3+jTxx0Lh7fDibkFVJZzpRL9iZ
         +4GsKjP64OFhM48QwmPOslgMtA5kW15rIcqbVjSP+VozFAnSKahFl7fXweroGyigI2RS
         zBl0TuLa70EayCtWBkfut27vlrLjtfHAt9zYpGmsjndxg1nvT+0YDBi6iMTipAL2OmE7
         ujIbBEBsV+9YodQ7TjcmlG2tsStFFa6ZEqJuTGV4fV7hb7o340A9NHalzH+5l8OXX1nX
         YBW+Mb167jIuoD+7fExdMuES0kkhjD0dDwVEOAm9cSzfga+nLMg3ytrHpROF74jzqe7n
         FjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883491; x=1797488291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=m9JGz2luAkRiV8KaQ7SOQid6sDPZUb9C2cE2pLhm6Re3EqtpnNPtgT/SjzVHwXipVX
         vud6GXpyY0eTd7pWY/7gueYVBRCaPlIZYS47WYSjmQictHZFSGYuXf+N01t1nFinaHeH
         Czpa3iHuCf81MpcxAGBJz/LW7+nwgX7Rxw1YJptkcVbig3hPS9Gm2cLEs8IdtlW2FZrF
         IHM6PrQe+9xnvdEhG5340/Ufr1AGuM74BHUltrMsWRDIvZpSyFgiXQg2JXC+lCVeujE0
         idNoMRlVMLvfns1jRN5l+jaPVzsA0VbsCuZPvvbl0/Qv9m8k56Aq+tEyrwLy23ozusHK
         zMig==
X-Forwarded-Encrypted: i=1; AL+hErH8qg0Q+Ci5a5YiTA7SMqF1XzrEUrHVKEFBjezVSlIF2zrdxWDxICoo58upHShRUwAReo75sYK3Bj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkPkMQkxb1/7bd0hUKP0DElxGdT4Yk46EfXfW/5Ld820JcFyU2
	IFozAVavhYcpk+b8+VIPy2DZTtGdGkmxDpc+eAcrblLqFFuFqzI3LJA2
X-Gm-Gg: AZFdTZfypOWW7ILWQwH+r1ZjdoXZugfpDBb+WOOg9CrTmVQ735y3Af0eaoHDUpnRJ9T
	azlJ/9zJaVJEZ2KMzYEXosEb/i5Cj4o2GwhorHr+dX9WNm0AgET8iGTO+v3c8RQrtmSO+7b9LY9
	3o2df/NXBlGqPYb4FaLTPrdZMivzM16slWZep7yyDTGbRBhXRRmb0DvVxXFby8dbE8I5zHSdWog
	OxEQ+Vk2XodIAG+H0ErAQ5ohcEFRUwHuohRxefVQ214R98aYssnF1/aNTtc1ZxKgFf6LO538McZ
	wIzqywFE/r9Tihm8Yv3RmVE1fms+1PXE0GRQNIdD+xFnvS3L5RdZFYwiC+t1z5XLz3pmrmPyV2G
	siG0vskRjc6Np3kEuE3PtALAXAJGalBlNGrVPUUDkuqOnURfw44HyXIzHZxSUcZnYbvY6+JnLBC
	FzxGKPoAkFq7XdGERLA4dbX6wNUyCjZsbdB7oYKzFE42wRPGEoynNdnLQqc5wjd8ZtlUQJXyyg3
	tWcU+ncLtbADl6TWzpnBUmJiMvkJC2GkvdkWlgiV6y10TiOlDUkKiVfdnbEDIHcl5uwZJpO7vfA
	i062Beu4omyshHA2RFg4GyKyxN/9lefTHwsDcV6XXMhonCVVFws0BJSz1UHZYRAm6Su5vBO9Y/u
	4z/LrzeuvEg==
X-Received: by 2002:a17:90b:1d45:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b86f5106fdmr5007145a91.36.1796883490766;
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm2370317a91.0.2026.12.09.22.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Message-ID: <5e397f7a-5434-4df0-8a90-be34d40d00cb@gmail.com>
Date: Thu, 10 Dec 2026 14:18:06 +0800
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> I have the platform, I currently use it for my developpements and
> therefore I care about the clock controller driver and the SPI
> controller driver not being constantly broken. I would like to step up
> to help the Nuvoton team (not visible in the diff since they created
> an MA35D1 catch-all entry) in the maintaince of this driver.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   MAINTAINERS | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..cfceb0a635dc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19982,6 +19982,13 @@ F:     drivers/nubus/
>   F:     include/linux/nubus.h
>   F:     include/uapi/linux/nubus.h
>
> +NUVOTON MA35D1 SPI CONTROLLER DRIVER
> +M:     Miquel Raynal <miquel.raynal@bootlin.com>
> +L:     linux-spi@vger.kernel.org
> +S:     Maintained
> +F:     Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
> +F:     drivers/spi/spi-ma35d1-qspi.c
> +
>   NUVOTON NCT6694 MFD DRIVER
>   M:     Ming Yu <tmyu0@nuvoton.com>
>   S:     Supported
>
> --
> 2.56.0
>

Hi Miquel,

Thanks for stepping up to help maintain the MA35D1 QSPI driver.
I'm glad to have your help with it.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang


