Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856324;
	b=x1rXIDNX69+UnRhVyKmG0S6Ecv16Usje8g0j5adcDRkeIzPgzirYvCOBB6tGwzHDNeUY
	 4QU5FMQaeV2PXgGPe0ncV3jBabYvi+6W335jkSnS/vtWkCu78MUMMNgjf9OWRGgeJPe5z
	 TD1bMS2WgOcUHjverYzW9XlPDGFXT9xSWnfH/sh5A0Ud//zi4NG6J+eih+GXafoX0PGVP
	 ygV5QJMWam9jCAo4z8JL7c6ij+X7zUxLdQmwHx6KoIko+yGpcGxdT3ACgZ5fxM6Hp+GcN
	 s/0FfQWC4F8YN4jFTXkmmes1yZPI21N+1SqTW9UtafLCzem97oFogCLYHfJvEm4o7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856324;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=oBOEDOOvdA5mGIfKm09chvaM6uutdUPJWfMDislpAGg=;
	b=VT2XH5/uMAyLxDOSF3u3D2uDBpUr8Y6DIAZDEIrqAXi9Pk0gncHxUJYk6v1WgFNZNlsQ
	 0Uz1kYEVZzCy8+Dbd/Ya3AbpYl5YFYkcMuuNUJs2fI12QzQ3lyQ+XNHnCnKvdkqM5Fdkq
	 qciZK6z1HfBgTuJzcV61oP6SURPp9+1slkkX1RKqtLUofbR+5o0psqMR81+fZNa7t6fNO
	 zxVm7FNJppCXyfv8qkffX13VH+9Ajsv928tMeHnVlkLNBVApqnWY2uI4eTA+efJkifnmD
	 aKqSUYM4h0s9NiZd7PE6tl5Mlci1Z0xvBngmwp59xy9I0gBTRC3TM+VQ3vB4bO+3NnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXU6GVia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D28B606A31D;
	Wed,  9 Dec 2026 22:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXU6GVia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAE31F0092B;
	Wed,  9 Dec 2026 22:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856324;
	bh=oBOEDOOvdA5mGIfKm09chvaM6uutdUPJWfMDislpAGg=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=UXU6GVialQ9wWa/SGyjYYV9LlGUgWG/OWhZnPQBtWXhwOFVqxX8IGgjnZdg5nzKOT
	 XETPeiZ3gSTPyfvSP2hi8gbebfMTEQMMZi6GIOTO2r1rGRYlo9xyqetV6dXTa6OR61
	 AYpZXOXRReoK4qu9QIfFJUejaobN+cfupDClOeHwMncdf3m4lfQ2ccu59mYByUiA5Q
	 deUxciCxVaeTOYWY7b1jTGm6W3CYcjvpgd1NHEtg7GR/mnPh98w9YrwEY8X3Nh6BD+
	 6k5KKhqVoJww1+/yPnlbOZdHwiZIImUf1XwqlteMW5/r5vuqTHVLe8fgg85hzvK7rK
	 rUraYukMo0WBA==
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 23:45:21 +0100
Message-Id: <DNGKEMA8YQWM.ETTABHZLP2JF@kernel.org>
Subject: Re: [PATCH v8 2/3] rust: spi: add SPI driver abstractions
Cc: <linux-spi@vger.kernel.org>, <rust-for-linux@vger.kernel.org>, "Mark
 Brown" <broonie@kernel.org>, <ojeda@kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Shuai Liu" <847807867@qq.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com>
 <20261114010745.82389-1-847807867@qq.com>
 <tencent_9EE5F19BC870FDC4DC279ADD67A4B358AC09@qq.com>
In-Reply-To: <tencent_9EE5F19BC870FDC4DC279ADD67A4B358AC09@qq.com>

On Sat Nov 14, 2026 at 2:07 AM CET, Shuai Liu wrote:
> +    extern "C" fn remove_callback(sdev: *mut bindings::spi_device) {
> +        // SAFETY: `sdev` is a valid pointer to a `struct spi_device`.
> +        let sdev =3D unsafe { &*sdev.cast::<SpiDevice<device::CoreIntern=
al<'_>>>() };
> +
> +        // SAFETY: `remove_callback` is only ever called after a success=
ful call to
> +        // `probe_callback`, hence it's guaranteed that `SpiDevice::set_=
drvdata()` has been called
> +        // and stored a `Pin<KBox<T::Data<'_>>>`.
> +        let data =3D unsafe { sdev.as_ref().drvdata_borrow::<T::Data<'_>=
>() };
> +
> +        T::unbind(sdev, data);

Please drop the unbind() callback, also see [1]. With the you can also drop
remove_callback() entirely.

[1] https://lore.kernel.org/driver-core/20261112005455.1224352-1-dakr@kerne=
l.org/

> +    }
> +
> +    extern "C" fn shutdown_callback(sdev: *mut bindings::spi_device) {
> +        // SAFETY: `shutdown_callback` is only ever called for a valid `=
sdev`
> +        let sdev =3D unsafe { &*sdev.cast::<SpiDevice<device::CoreIntern=
al<'_>>>() };
> +
> +        // SAFETY: `shutdown_callback` is only ever called after a succe=
ssful call to
> +        // `probe_callback`, hence it's guaranteed that `SpiDevice::set_=
drvdata()` has been called
> +        // and stored a `Pin<KBox<T::Data<'_>>>`.
> +        let data =3D unsafe { sdev.as_ref().drvdata_borrow::<T::Data<'_>=
>() };
> +
> +        T::shutdown(sdev, data);
> +    }
> +
> +    /// Returns the driver's private data from the matching entry in the=
 [`spi::IdTable`], if any.

I'd avoid using "driver's private data" as it usually means the driver's bu=
s
device private data.

> +    ///
> +    /// If this returns `None`, it means there is no match with an entry=
 in the [`spi::IdTable`].
> +    fn spi_id_info(dev: &SpiDevice) -> Option<&'static <Self as driver::=
Adapter>::IdInfo> {

If you want this in a separate function, it should take a &SpiDevice<Bound>=
 even
though it is private.

> +/// The spi device representation.
> +///
> +/// This structure represents the Rust abstraction for a C `struct spi_d=
evice`. The
> +/// implementation abstracts the usage of an existing C `struct spi_devi=
ce` that
> +/// gets passed from the C side.
> +///
> +/// # Invariants
> +///
> +/// A [`SpiDevice`] instance represents a valid `struct spi_device` crea=
ted by the C portion of
> +/// the kernel.
> +#[repr(transparent)]
> +pub struct SpiDevice<Ctx: device::DeviceContext =3D device::Normal>(
> +    Opaque<bindings::spi_device>,
> +    PhantomData<Ctx>,
> +);

Since it already gains the Rust module prefix, users can refer to this as
spi::Device, which is what all other buses do as well.

> +impl<Ctx: device::DeviceContext> SpiDevice<Ctx> {
> +    fn as_raw(&self) -> *mut bindings::spi_device {
> +        self.0.get()
> +    }
> +}
> +
> +/// A single SPI transfer.
> +///
> +/// A transfer transmits, receives, or transmits and receives simultaneo=
usly (full duplex).
> +/// A sequence of transfers is submitted to the device as a single messa=
ge with
> +/// [`SpiDevice::transfer`].
> +///
> +/// The buffers don't need to be DMA-safe: the data is copied into DMA-s=
afe bounce buffers
> +/// internally, since Rust slices may be located anywhere (e.g. on the s=
tack).
> +pub struct Transfer<'buf> {
> +    tx: Option<&'buf [u8]>,
> +    rx: Option<&'buf mut [u8]>,
> +}
> +

I'd suggest to split out the I/O primitives into a separate patch and leave=
 the
device, driver and bus abstractions as a separate patch.

> +    /// Executes a sequence of [`Transfer`]s as a single SPI message.
> +    ///
> +    /// This is the primitive that all I/O methods are built on; it maps=
 to the C `spi_sync()`
> +    /// API. The transfers are executed in order with the chip select as=
serted for the whole
> +    /// message.
> +    ///
> +    /// # Examples
> +    ///
> +    /// ```ignore
> +    /// use kernel::spi::{self, Transfer};
> +    ///
> +    /// fn read_register(dev: &spi::SpiDevice<kernel::device::Bound>, re=
g: u8) -> Result<u8> {
> +    ///     let cmd =3D [reg];
> +    ///     let mut val =3D [0u8; 1];
> +    ///     dev.transfer(&mut [Transfer::write(&cmd), Transfer::read(&mu=
t val)])?;
> +    ///     Ok(val[0])
> +    /// }
> +    /// ```

I suggest to expose this as I/O backend [1], such that SPI can use the comm=
on
register!() definition infrastructure [2], projections and views. Primitive=
 for
bulk and full duplex transfers can remain separate.

[1] https://rust.docs.kernel.org/kernel/io/trait.IoCapable.html
[2] https://rust.docs.kernel.org/kernel/io/register/index.html
