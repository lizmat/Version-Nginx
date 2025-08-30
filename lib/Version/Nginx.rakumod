use Version::Raku:ver<0.0.2+>:auth<zef:lizmat>;

class Version::Nginx:ver<0.0.1>:auth<zef:lizmat> is Version::Raku {
    multi method as-generic-range(Version::Nginx:U: Str:D $spec --> Slip:D) {
        if $spec.contains("-") {
            my str @parts = $spec.split(/ \s* '-' \s* /);
            (">=", Version::Nginx.new(@parts[0]),  # UNCOVERABLE
             "<=", Version::Nginx.new(@parts[1])
            ).Slip
        }
        else {
            $spec.split(/ \s* ',' \s* /).map({
                if .ends-with("+") {
                    my $from := .chop;
                    my @parts = $from.split('.');
                    $_ = .Int + 1 with @parts.tail;
                    ('>=', Version::Nginx.new($from),
                     '<',  Version::Nginx.new(@parts.join('.'))
                    ).Slip
                }
                else {
                    ('==', Version::Nginx.new($_)).Slip
                }
            }).Slip
        }
    }
}

# vim: expandtab shiftwidth=4
