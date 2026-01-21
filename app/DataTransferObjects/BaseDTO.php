<?php

namespace App\DataTransferObjects;

use Illuminate\Http\Request;
use ReflectionClass;
use ReflectionProperty;

abstract class BaseDTO
{
    /**
     * Create a new DTO instance from a Request object.
     */
    public static function fromRequest(Request $request): static
    {
        return new static($request->all());
    }

    /**
     * Create a new DTO instance from an array.
     */
    public static function fromArray(array $data): static
    {
        return new static($data);
    }
    
    public function toArray(): array
    {
        $reflection = new ReflectionClass($this);
        $properties = $reflection->getProperties(ReflectionProperty::IS_PUBLIC);
        $array = [];
        
        foreach ($properties as $property) {
            if ($property->isInitialized($this)) {
                $array[$property->getName()] = $property->getValue($this);
            }
        }
        
        return $array;
    }
}
