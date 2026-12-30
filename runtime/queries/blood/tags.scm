(namespace_item
  .
  [
    (identifier)
    (raw_identifier)
  ] @name) @definition.module

(fn_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.function

(struct_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.struct

(enum_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.enum

(trait_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.interface

(service_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.interface

(type_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.type

(const_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.constant

(layer_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.class

(bundle_item
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.module

(field
  name: [
    (identifier)
    (raw_identifier)
  ] @name) @definition.field

(test_item
  name: (string) @name) @definition.function
