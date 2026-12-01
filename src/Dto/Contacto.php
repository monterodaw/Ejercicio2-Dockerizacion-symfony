<?php

namespace App\Dto;

use Symfony\Component\Validator\Constraints as Assert;

class Contacto
{
    #[Assert\NotBlank(message: 'El nombre es obligatorio.')]
    #[Assert\Length(min: 3, minMessage: 'El nombre debe tener al menos {{ limit }} caracteres.')]
    public ?string $nombre = null;

    #[Assert\NotBlank(message: 'El correo electrónico es obligatorio.')]
    #[Assert\Email(message: 'El formato del correo no es válido.')]
    public ?string $email = null;

    #[Assert\NotBlank(message: 'El mensaje no puede estar vacío.')]
    public ?string $mensaje = null;
}

