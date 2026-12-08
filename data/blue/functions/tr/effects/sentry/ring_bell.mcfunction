advancement revoke @s only blue:tr/ability/ring_bell
stopsound @a[distance=..48] block block.bell.use
playsound block.bell.use player @a[distance=..48] ~ ~ ~ 2.25 0.7
effect give @e[type=#raiders,distance=..128] glowing 10 0 true
execute anchored eyes positioned ^ ^ ^1 if block ~ ~ ~ bell align xyz run particle scrape ~0.5 ~0.5 ~0.5 0 0 0 20 12
execute anchored eyes positioned ^ ^ ^2 if block ~ ~ ~ bell align xyz run particle scrape ~0.5 ~0.5 ~0.5 0 0 0 20 12
execute anchored eyes positioned ^ ^ ^3 if block ~ ~ ~ bell align xyz run particle scrape ~0.5 ~0.5 ~0.5 0 0 0 20 12
execute anchored eyes positioned ^ ^ ^4 if block ~ ~ ~ bell align xyz run particle scrape ~0.5 ~0.5 ~0.5 0 0 0 20 12
execute anchored eyes unless block ^ ^ ^1 bell unless block ^ ^ ^2 bell unless block ^ ^ ^3 bell unless block ^ ^ ^4 bell positioned ^ ^ ^5 align xyz run particle scrape ~0.5 ~0.5 ~0.5 0 0 0 20 12