module FreydCategoriesForCAP

@nospecialize

using MatricesForHomalg

using CAP

using MonoidalCategories

using LinearAlgebraForCAP

using AdditiveClosuresForCAP

using LinearClosuresForCAP

include("init.jl")

include("post_init.jl")

# export all symbols
# many thanks to https://discourse.julialang.org/t/exportall/4970/16
for n in names(@__MODULE__; all=true)
    if Base.isidentifier(n) && n ∉ (Symbol(@__MODULE__), :eval, :include, :__init__, :CAP_STATE) && n ∉ ExcludedNames
        @eval export $n
    end
end

for dep in (MatricesForHomalg, CAP, MonoidalCategories, LinearAlgebraForCAP, AdditiveClosuresForCAP, LinearClosuresForCAP)
    for n in names(dep; all=true, imported=true)
        if Base.isexported(dep, n) && n ∉ ExcludedNames &&
           (!isdefined(dep, n) || !(getfield(dep, n) isa Module))
            Core.eval(@__MODULE__, Expr(:export, n))
        end
    end
end

end # module FreydCategoriesForCAP
