Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127005;
	b=U6KAblPDE1KTYsBNcGQMqUHdmr3Deh3GDEzrLs5ZKRXwphBOmNlwOzRMbSRY0WdEq+ns
	 KHgXiAy0eiEaZ3NLy9+4YZjeYHs81spjZ73lSsbNV+HjUZ2s/luDQJgKSmBypmlhKJES0
	 ptZeixr8zg0R3V13lA4Bb7v4XhBMahszWh3BoEjNtpYqyCQHb11k7xHRLp5WYvzX2WTFb
	 +ulvipm2VMOsm5upppGBYlUr+8z6Sn/vc1+G8X6ODSodJ/GpqfjnUG5Fw9CqOb+cKqEF+
	 iV7YN4oNvJ3isQX4aph3dCUErnSnVFG+9LE7Yh3DrbVTbMxbQaUZn8aAB9tK4YMW15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127005;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Mw3kUqg6qNfG3+2KQHi6Spu+Cfu/Hzgn9Ow8pCEsD8A=;
	b=sOrykmIM+CALt0Np5LCNZ8cHtbjGRIKpAh4Gynzn+fmnK8dHllBKbwozsfCLDRHEr3nQ
	 t/KgzcE8GAokHJ5WBDVXiPxQJiRAU6ZaAq6K3j0gwvindQfzGSaAPZYPynNGhwRHmP/4R
	 teicnVZ8CesnmvaZBCKtiSsztngxGgdrMOgbqnr4M/QEmClti3cZNds9i/QcGIUhmJoEU
	 ufY6oMQDSnea9bBpNtm6HeTRkwCjUt9kCYoHVCxRkonFkGZUfvI9mNEFTZmqd5WQYkYnW
	 C0xlCdl6QjDTOukA8MOyArxCLbfgzjZmzP1Vi5baWtuM4t9/7tP1NMbJNFbVOy/sXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd44NIb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80357606A31A
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 15:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd44NIb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34781F000D9;
	Thu, 24 Dec 2026 15:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127005;
	bh=Mw3kUqg6qNfG3+2KQHi6Spu+Cfu/Hzgn9Ow8pCEsD8A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bd44NIb0bYRFvzYRNPg3yLXieD2QydnBTkeGNa31eksS04cAhoNllN06MNEoZV7oy
	 1y93cOQ2xT0yK9660EhzG79cxvVCh9puBDeWNS0bJHgjXrQHF+7W+R4r8fYxfbs4QB
	 ZX9LxFTBaHfBcFV31VTqsIbYBzcmWUAvYgT2lUP3R72iMZHZlMLng7um6TQswhy8HU
	 YVz1aTaw1HKOipono8F0KcF2GKXv0+LSZkZKQrv16e4cguyYFlDblr3pnnrZhJHRSV
	 nUBCTKdBHroLybshlr2ZcqAO2ZR1fTOiNH8w5NXCVMxr/W8c6UvGk/GZwIw3u8I8uH
	 1U9TiizH+ncMw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 015033DE8783;
	Thu, 24 Dec 2026 15:43:21 +0000 (GMT)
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
Subject: Re: [PATCH 1/3] spi: topcliff-pch: fix the message queue flush
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
In-Reply-To: <20261216155359.897024-1-sashal@kernel.org>
References: <20261216155359.897024-1-sashal@kernel.org>
Date: Thu, 24 Dec 2026 15:43:19 +0000
Message-Id: <179812699944.962067.13938676046565860541.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1655; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+skcossAaGsZxsoFVdh51s4qGENq0svB1rIGBZ2xz0Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1bWeoGM2YX1Dlut/Bh6NAO18woa6j6vmlad0KJY2rf
 77iCivuKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwEQsKhj+KUl+f8G8/8lLxWkX
 X6RreHd94LOLU+z4Wsi9Z5rupqBkDYY/vM8iWm4dq7H3lTKJSe755/EyfUnHYVbnEKmQu1MYz/h
 zAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add pch_spi_flush_queue(), which moves the queue to a local list under
> data->lock, then unlinks each message before it sets the status and runs
> the completion without the lock held. Use it in all three places.

> Found while reading the code around a lockdep report from slockdep.

> +static void pch_spi_flush_queue(struct pch_spi_data *data, int status)
> +{
> +	struct spi_message *pmsg, *tmp;
> +	LIST_HEAD(msgs);
> +
> +	spin_lock(&data->lock);
> +	list_splice_init(&data->queue, &msgs);

When we trip the -ENOMEM case we might have scheduled another invocation
of the work item due to something else being submitted.  This splice
will drain the new message, then when the work runs it assumes it was
scheduled with some work on it and try to treat the list head as though
it were embedded in a spi_message which isn't going to go well.  This
needs a check for the list being empty adding to the worker or
something.

> @@ -560,15 +576,7 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
>  
>  	if (!data->pkt_rx_buff) {
>  		/* flush queue and set status of all transfers to -ENOMEM */
> -		list_for_each_entry_safe(pmsg, tmp, data->queue.next, queue) {
> -			pmsg->status = -ENOMEM;
> -
> -			if (pmsg->complete)
> -				pmsg->complete(pmsg->context);
> -
> -			/* delete from queue */
> -			list_del_init(&pmsg->queue);
> -		}
> +		pch_spi_flush_queue(data, -ENOMEM);

The failed allocation was for the current message which is already
dequeued and in flight, I think we need to propagate the error to the
caller here.  This was already buggy.

-- 
Mark Brown <broonie@kernel.org>
