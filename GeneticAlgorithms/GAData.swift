import Foundation

struct GAConcept: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let whatItDoes: String
    let knapsackAnalogy: String
    let whyItMatters: String
    let deepDive: String
    let stepNumber: Int?

    init(title: String, icon: String, whatItDoes: String, knapsackAnalogy: String, whyItMatters: String, deepDive: String, stepNumber: Int? = nil) {
        self.title = title
        self.icon = icon
        self.whatItDoes = whatItDoes
        self.knapsackAnalogy = knapsackAnalogy
        self.whyItMatters = whyItMatters
        self.deepDive = deepDive
        self.stepNumber = stepNumber
    }
}

struct SelectionType: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let summary: String
    let deepDive: String
}

struct BonusConcept: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let whatItIs: String
    let knapsackAnalogy: String
    let whyItMatters: String
    let deepDive: String
}

// MARK: - Stages Data

let gaStages: [GAConcept] = [
    GAConcept(
        title: "Initialization",
        icon: "dice.fill",
        whatItDoes: "Randomly generate a set of candidate solutions to start with.",
        knapsackAnalogy: "Randomly fill bags with different combinations of items.",
        whyItMatters: "Gives the algorithm a diverse gene pool to evolve from.",
        deepDive: """
        Initialization is the very first step — you create your starting population. Each individual in the population is a candidate solution, typically represented as a binary string (chromosome) where each bit indicates whether an item is included (1) or excluded (0).

        Key considerations:
        • Population size matters — too small and you lack diversity, too large and it's computationally expensive. Typical sizes range from 50 to 500.
        • Random initialization ensures the search starts from many different points in the solution space, reducing the chance of missing the global optimum.
        • Some approaches use heuristic initialization (e.g., greedy algorithms) to seed part of the population with decent solutions, while keeping the rest random for diversity.
        • The initial population defines the gene pool — all future solutions are built from recombining and mutating these starting chromosomes.

        Example: For a 5-item knapsack, one individual might be [1, 0, 1, 1, 0] meaning items 1, 3, and 4 are in the bag.
        """,
        stepNumber: 1
    ),
    GAConcept(
        title: "Fitness Evaluation",
        icon: "star.fill",
        whatItDoes: "Score how good each solution is based on the problem's goal.",
        knapsackAnalogy: "Total the value of items in each bag without exceeding the weight limit.",
        whyItMatters: "Without a score you can't know what to keep or throw away.",
        deepDive: """
        The fitness function is the heart of any genetic algorithm — it defines what "good" means. Every individual in the population is evaluated and assigned a fitness score.

        Key considerations:
        • The fitness function must accurately reflect the problem's objective. For the knapsack problem, it's the total value of selected items.
        • Constraint handling is crucial — if a bag exceeds the weight limit, you need a penalty strategy. Common approaches:
          - Death penalty: assign fitness of 0 to invalid solutions
          - Proportional penalty: subtract a penalty proportional to the constraint violation
          - Repair: fix invalid solutions by removing items until they're valid
        • Fitness evaluation is often the most computationally expensive part of a GA, especially for complex real-world problems.
        • Relative fitness matters more than absolute values — what matters is how individuals compare to each other.

        Example: Bag [1, 0, 1, 1, 0] with item values [£10, £5, £8, £12, £3] has fitness = 10 + 8 + 12 = £30 (assuming it's within the weight limit).
        """,
        stepNumber: 2
    ),
    GAConcept(
        title: "Selection",
        icon: "hand.point.up.fill",
        whatItDoes: "Pick the best-performing solutions to become parents.",
        knapsackAnalogy: "Choose the highest-valued bags to breed from.",
        whyItMatters: "Ensures good traits survive into the next generation.",
        deepDive: """
        Selection is how you decide which individuals get to reproduce. It creates evolutionary pressure — better solutions are more likely to pass on their genes.

        The balance between selection pressure and diversity is critical:
        • Too much pressure (always picking the best) → premature convergence, the population becomes homogeneous too quickly
        • Too little pressure (nearly random selection) → slow convergence, the algorithm behaves like random search

        Selection operates on the principle of "survival of the fittest" but with randomness — even weaker individuals have some chance of being selected, preserving genetic diversity.

        Parent selection typically happens in pairs — two parents are selected, then crossover produces one or two children. This process repeats until enough children are created for the next generation.

        See the Selection Types tab for detailed breakdowns of each method.
        """,
        stepNumber: 3
    ),
    GAConcept(
        title: "Crossover",
        icon: "arrow.triangle.swap",
        whatItDoes: "Combine two parent solutions to produce a child.",
        knapsackAnalogy: "Splice two bags' bit strings at a random point to make a new bag.",
        whyItMatters: "Mixes the strengths of two solutions into one potentially better one.",
        deepDive: """
        Crossover (recombination) is the primary exploration operator. It takes genetic material from two parents and combines it to create offspring.

        How single-point crossover works:
        1. Pick a random crossover point along the chromosome
        2. Child 1 gets Parent A's genes before the point + Parent B's genes after
        3. Child 2 gets Parent B's genes before the point + Parent A's genes after

        Example:
        Parent A: [1, 1, 0, | 1, 0] → Child 1: [1, 1, 0, 0, 1]
        Parent B: [0, 1, 1, | 0, 1] → Child 2: [0, 1, 1, 1, 0]

        Key considerations:
        • Crossover rate (typically 0.6–0.9) controls how often crossover happens vs. parents passing through unchanged.
        • The idea is that if Parent A has good items in positions 1–3 and Parent B has good items in positions 4–5, crossover might produce a child with the best of both.
        • Crossover doesn't always improve things — it's a probabilistic operator. But over many generations, beneficial combinations tend to accumulate.

        See the Bonus Concepts tab for crossover variants (two-point, uniform).
        """,
        stepNumber: 4
    ),
    GAConcept(
        title: "Mutation",
        icon: "bolt.fill",
        whatItDoes: "Randomly tweak a solution by a small amount.",
        knapsackAnalogy: "Flip a random bit — add or remove a single item from the bag.",
        whyItMatters: "Stops the whole population converging on the same suboptimal answer.",
        deepDive: """
        Mutation introduces random changes to individual chromosomes. It's the algorithm's way of maintaining diversity and exploring new areas of the solution space.

        How it works:
        • Each bit in a chromosome has a small probability (mutation rate) of being flipped
        • Typical mutation rates: 1/n where n is chromosome length, or 0.01–0.05
        • A mutation rate of 0.01 means each bit has a 1% chance of flipping

        Why mutation is essential:
        • Crossover can only recombine existing genetic material — if no individual in the population has a particular bit set to 1, crossover alone can never discover it
        • Mutation can reintroduce lost genetic material
        • It acts as a safeguard against premature convergence

        The mutation rate is a balancing act:
        • Too low → population loses diversity, gets stuck in local optima
        • Too high → the search becomes random, destroying good solutions faster than they can be built
        • The sweet spot maintains just enough randomness to explore while preserving good solutions

        Think of mutation as the "innovation" operator — small random experiments that occasionally lead to breakthroughs.
        """,
        stepNumber: 5
    ),
    GAConcept(
        title: "Replacement",
        icon: "arrow.2.squarepath",
        whatItDoes: "Swap the old generation out for the newly created one.",
        knapsackAnalogy: "The child bags take the place of the parent bags.",
        whyItMatters: "Moves the population forward toward progressively better solutions.",
        deepDive: """
        Replacement (survivor selection) determines which individuals make it into the next generation. This is where the old population transitions to the new one.

        Common replacement strategies:
        • Generational replacement: the entire parent population is replaced by offspring. Simple but can lose the best solution if it wasn't selected as a parent.
        • Steady-state replacement: only one or two individuals are replaced at a time, keeping most of the population intact between generations.
        • Elitist replacement: the best individual(s) from the current generation are guaranteed a spot in the next generation (see Elitism in Bonus Concepts).
        • (μ + λ) replacement: parents and offspring compete together for survival — the best μ individuals from both groups survive.
        • (μ, λ) replacement: only offspring compete — parents are discarded entirely. Requires λ > μ.

        The choice of replacement strategy affects convergence speed and population diversity. Elitist strategies converge faster but risk premature convergence. Generational strategies maintain more diversity but converge slower.
        """,
        stepNumber: 6
    ),
    GAConcept(
        title: "Termination",
        icon: "stop.circle.fill",
        whatItDoes: "Decide when the algorithm has run long enough and stop.",
        knapsackAnalogy: "Stop when the bag value is good enough or a generation limit is hit.",
        whyItMatters: "Prevents the algorithm running forever with diminishing returns.",
        deepDive: """
        Termination criteria define when the algorithm should stop running. Since GAs are iterative, you need clear stopping conditions.

        Common termination criteria:
        • Maximum generations: stop after a fixed number of generations (e.g., 1000). Simple and predictable.
        • Fitness threshold: stop when a solution reaches a target fitness value. Useful when you know what "good enough" looks like.
        • Stagnation: stop when the best fitness hasn't improved for N generations. Indicates the algorithm has likely converged.
        • Time limit: stop after a fixed wall-clock time. Practical for real-world applications with deadlines.
        • Convergence: stop when the population has become too homogeneous (all individuals are very similar).

        In practice, multiple criteria are often combined:
        "Stop when fitness reaches 95% of the theoretical optimum, OR after 500 generations with no improvement, OR after 10,000 total generations — whichever comes first."

        After termination, the best individual found across all generations is returned as the solution. This is why elitism is valuable — it guarantees the best solution is never lost.
        """,
        stepNumber: 7
    )
]

// MARK: - Selection Types Data

let selectionTypes: [SelectionType] = [
    SelectionType(
        title: "Roulette Wheel",
        icon: "circle.dotted",
        summary: "Each individual gets a chance proportional to its fitness score — fitter solutions just have a bigger slice of the wheel.",
        deepDive: """
        Roulette wheel selection (fitness-proportionate selection) assigns each individual a probability of being selected that is directly proportional to its fitness.

        How it works:
        1. Calculate total fitness of the population
        2. Each individual's selection probability = its fitness / total fitness
        3. Spin the "wheel" — generate a random number and see which individual's slice it lands on

        Example with 4 bags:
        • Bag A: fitness 30 → 30/100 = 30% chance
        • Bag B: fitness 10 → 10/100 = 10% chance
        • Bag C: fitness 45 → 45/100 = 45% chance
        • Bag D: fitness 15 → 15/100 = 15% chance

        Strengths:
        • Simple to implement and understand
        • Maintains proportional selection pressure

        Weaknesses:
        • A single very fit individual can dominate (if one has fitness 900 and others have 10, it's selected ~90% of the time)
        • Doesn't work well when fitness values are very close together (selection becomes nearly random)
        • Sensitive to fitness scaling — adding a constant to all fitness values changes selection probabilities
        """
    ),
    SelectionType(
        title: "Tournament",
        icon: "trophy.fill",
        summary: "Pick k random individuals, the fittest one wins and becomes a parent.",
        deepDive: """
        Tournament selection randomly picks a small group (tournament) from the population and selects the best individual from that group.

        How it works:
        1. Randomly select k individuals from the population (tournament size)
        2. Compare their fitness values
        3. The individual with the highest fitness wins and becomes a parent
        4. Repeat for each parent needed

        Tournament size (k) controls selection pressure:
        • k = 2 (binary tournament): gentle pressure, good diversity preservation
        • k = 5–7: moderate pressure, commonly used
        • k = population size: always selects the best individual (maximum pressure)

        Strengths:
        • Easy to implement — no need to calculate total fitness
        • Selection pressure is easily adjustable via k
        • Works with negative fitness values (unlike roulette wheel)
        • Not sensitive to fitness scaling
        • Parallelizable — tournaments are independent

        Weaknesses:
        • Very low k values make selection nearly random
        • Very high k values cause premature convergence

        This is the most commonly used selection method in practice due to its simplicity and tunability.
        """
    ),
    SelectionType(
        title: "Rank-Based",
        icon: "list.number",
        summary: "Individuals are ranked by fitness and selected by rank, not raw score — reduces dominance by one very fit individual.",
        deepDive: """
        Rank-based selection sorts individuals by fitness and assigns selection probability based on their rank rather than their raw fitness value.

        How it works:
        1. Sort all individuals by fitness (worst to best)
        2. Assign ranks: worst = 1, second worst = 2, ..., best = N
        3. Selection probability is based on rank, not fitness value
        4. Linear ranking: P(rank i) = (2 - s)/N + 2i(s - 1) / (N(N - 1)) where s is the selection pressure parameter (1.0–2.0)

        Example with 4 bags:
        • Bag B: fitness 10 → rank 1 → ~10% chance
        • Bag D: fitness 15 → rank 2 → ~20% chance
        • Bag A: fitness 30 → rank 3 → ~30% chance
        • Bag C: fitness 45 → rank 4 → ~40% chance

        Notice: Bag C's fitness is 4.5x Bag B's, but its selection chance is only 4x. Ranking compresses the difference.

        Strengths:
        • Prevents super-fit individuals from dominating
        • Maintains consistent selection pressure regardless of fitness distribution
        • Works well when fitness values vary wildly

        Weaknesses:
        • Sorting adds computational overhead: O(N log N)
        • Ignores the magnitude of fitness differences — a slightly better individual gets the same rank advantage as a massively better one
        """
    ),
    SelectionType(
        title: "Elitist Selection",
        icon: "crown.fill",
        summary: "The top individual(s) are automatically carried forward — no competition needed.",
        deepDive: """
        Elitist selection guarantees that the best individual(s) in the current generation survive into the next generation unchanged.

        How it works:
        1. Identify the top n individuals by fitness (typically n = 1 or 2)
        2. Copy them directly into the next generation
        3. Fill the remaining slots using another selection method (tournament, roulette, etc.)

        This is often used as an addition to other selection methods rather than as a standalone approach.

        Example:
        • Generation 5 best bag: value = £47
        • Without elitism: this bag might be lost through crossover/mutation
        • With elitism: this bag is guaranteed to appear in generation 6

        Strengths:
        • Guarantees the best solution is never lost — monotonic improvement
        • Significantly speeds up convergence in practice
        • Very simple to implement (just copy the best)

        Weaknesses:
        • Can accelerate premature convergence if too many elites are preserved
        • Reduces genetic diversity in the population
        • The elite individual's genes can spread too quickly through the population

        Rule of thumb: preserve 1–2 elites in a population of 50–100. More than 5–10% elites usually hurts diversity.
        """
    )
]

// MARK: - Bonus Concepts Data

let bonusConcepts: [BonusConcept] = [
    BonusConcept(
        title: "Elitism",
        icon: "shield.checkered",
        whatItIs: "Automatically carry the best solution(s) into the next generation untouched.",
        knapsackAnalogy: "Your best bag is never accidentally destroyed by crossover or mutation.",
        whyItMatters: "Simple tweak that meaningfully speeds up convergence.",
        deepDive: """
        Elitism is one of the most impactful and easiest improvements you can make to a basic genetic algorithm.

        The problem it solves:
        In a standard GA, the best solution in generation N might not survive to generation N+1. Crossover could break it apart, mutation could flip a critical bit, or it might simply not be selected as a parent. This means the algorithm's best-ever solution can be lost.

        How elitism fixes this:
        • Copy the top 1–2 individuals directly into the next generation
        • They bypass selection, crossover, and mutation entirely
        • The rest of the population evolves normally

        Impact on performance:
        • Guarantees monotonic improvement — the best fitness never decreases across generations
        • Empirically shown to reduce the number of generations needed to converge by 20–50%
        • De Jong (1975) was one of the first to demonstrate its effectiveness

        Potential downsides:
        • The elite's genes spread through the population via crossover with other individuals
        • Over many generations, this can reduce diversity
        • Mitigation: keep the number of elites small relative to population size

        Implementation is trivial:
        1. Sort population by fitness
        2. Copy top N to next generation
        3. Generate remaining (populationSize - N) individuals normally
        """
    ),
    BonusConcept(
        title: "Adaptive Mutation Rate",
        icon: "slider.horizontal.3",
        whatItIs: "Start with a high mutation rate for exploration, lower it as the population converges.",
        knapsackAnalogy: "Early on you flip bits freely, later you make smaller and smaller adjustments.",
        whyItMatters: "Balances exploration early and exploitation late in the run.",
        deepDive: """
        Adaptive mutation dynamically adjusts the mutation rate during the algorithm's run, rather than keeping it fixed.

        The intuition:
        • Early generations: the population is diverse, solutions are far from optimal → high mutation rate to explore broadly
        • Later generations: good solutions have been found, you want to fine-tune → low mutation rate to exploit what you have

        Common adaptation strategies:

        1. Linear decay:
           rate(t) = rate_max - (rate_max - rate_min) * t / T
           where t is current generation and T is max generations

        2. Fitness-based:
           rate = rate_max if individual fitness < average fitness
           rate = rate_min if individual fitness > average fitness
           Poor solutions get mutated more aggressively

        3. Self-adaptive:
           The mutation rate itself is encoded in the chromosome and evolves alongside the solution. Individuals with good mutation rates produce better offspring, so the rate naturally tunes itself.

        4. 1/5th rule (from Evolution Strategies):
           If more than 1/5 of mutations are beneficial → increase rate
           If fewer than 1/5 are beneficial → decrease rate

        Benefits over fixed mutation rate:
        • Avoids the early-convergence vs. late-disruption trade-off
        • Can respond to the actual state of the population
        • Self-adaptive variants require no parameter tuning at all
        """
    ),
    BonusConcept(
        title: "Crossover Variants",
        icon: "scissors",
        whatItIs: "Single-point cuts once, two-point cuts twice, uniform randomly picks each gene from either parent.",
        knapsackAnalogy: "Different ways of mixing two knapsack bags together with varying amounts of disruption.",
        whyItMatters: "Each variant preserves or destroys parent structure differently — no single one is always best.",
        deepDive: """
        There are several ways to combine two parent chromosomes. Each trades off between preserving parent structure and creating novel combinations.

        Single-Point Crossover:
        • Pick one random cut point
        • Swap everything after the cut
        • Parent A: [1,1,0,|1,0] + Parent B: [0,1,1,|0,1]
        • Child 1:  [1,1,0,|0,1]   Child 2:  [0,1,1,|1,0]
        • Preserves blocks of genes on either side of the cut
        • Positional bias: genes near the ends are more likely to be separated

        Two-Point Crossover:
        • Pick two random cut points
        • Swap the segment between them
        • Parent A: [1,|1,0,1,|0] + Parent B: [0,|1,1,0,|1]
        • Child 1:  [1,|1,1,0,|0]   Child 2:  [0,|1,0,1,|1]
        • Less positional bias than single-point
        • Better at preserving structure at chromosome ends

        Uniform Crossover:
        • For each gene position, randomly choose which parent to take from (50/50)
        • Parent A: [1,1,0,1,0] + Parent B: [0,1,1,0,1]
        • Mask:     [A,B,A,B,A]
        • Child:    [1,1,0,0,0]
        • Maximum disruption — no positional bias at all
        • Good when gene positions are independent of each other

        Which to use:
        • If genes that are close together tend to work well together (linkage), single or two-point preserve that structure
        • If genes are independent, uniform crossover explores more combinations
        • When in doubt, test multiple variants and compare results
        """
    ),
    BonusConcept(
        title: "Premature Convergence",
        icon: "exclamationmark.triangle.fill",
        whatItIs: "When the population loses diversity too early and gets stuck on a suboptimal solution.",
        knapsackAnalogy: "All your bags start looking the same before finding the true best combination.",
        whyItMatters: "The main failure mode of GAs — mutation rate and population size are your main defenses.",
        deepDive: """
        Premature convergence is the most common reason a GA fails to find a good solution. It occurs when the population becomes too similar too quickly, losing the genetic diversity needed to explore the solution space.

        How it happens:
        1. A moderately fit individual appears early on
        2. Strong selection pressure causes its genes to spread rapidly
        3. Within a few generations, most individuals share similar chromosomes
        4. Crossover between similar parents produces similar children
        5. The population is "stuck" — it has converged on a local optimum

        Warning signs:
        • Average fitness is very close to best fitness
        • Most individuals in the population are identical or near-identical
        • Best fitness plateaus early and stops improving
        • Population diversity metrics (Hamming distance between individuals) drop sharply

        Defenses against premature convergence:
        • Larger population size — more individuals = more genetic material to work with
        • Higher mutation rate — reintroduces diversity (but too high = random search)
        • Tournament selection with small k — reduces selection pressure
        • Fitness sharing / niching — penalizes individuals that are too similar to others
        • Random immigrants — periodically inject random individuals into the population
        • Restart strategies — if convergence is detected, reinitialize part of the population

        The fundamental tension:
        You want enough selection pressure to make progress (exploitation) but enough diversity to avoid getting stuck (exploration). This exploration–exploitation trade-off is central to all evolutionary algorithms.
        """
    ),
    BonusConcept(
        title: "Multi-Objective GA",
        icon: "chart.bar.xaxis.ascending",
        whatItIs: "Optimize for more than one fitness criterion at the same time.",
        knapsackAnalogy: "Maximize bag value while also minimizing the number of items carried.",
        whyItMatters: "Real-world problems rarely have just one goal — NSGA-II is the classic algorithm for this.",
        deepDive: """
        Multi-objective genetic algorithms (MOGAs) handle problems where you need to optimize multiple, often conflicting, objectives simultaneously.

        The key concept — Pareto dominance:
        Solution A dominates Solution B if A is at least as good as B in all objectives and strictly better in at least one.

        Example objectives for knapsack:
        1. Maximize total value
        2. Minimize total weight
        3. Minimize number of items

        A bag worth £50 with 3 items doesn't clearly beat a bag worth £45 with 2 items — they represent different trade-offs. Both are "Pareto optimal."

        The Pareto front:
        • The set of all non-dominated solutions forms the Pareto front
        • No solution on the front is strictly better than another
        • The goal is to find a diverse, well-spread Pareto front

        NSGA-II (Non-dominated Sorting Genetic Algorithm II):
        The gold standard algorithm, introduced by Deb et al. (2002):
        1. Non-dominated sorting: classify population into fronts (front 1 = non-dominated, front 2 = dominated only by front 1, etc.)
        2. Crowding distance: within each front, prefer individuals that are in less crowded regions (to maintain diversity)
        3. Selection: prefer lower front number, then higher crowding distance
        4. Standard crossover and mutation operators

        Real-world applications:
        • Engineering design: minimize cost, maximize strength, minimize weight
        • Scheduling: minimize time, maximize resource utilization, minimize cost
        • Portfolio optimization: maximize return, minimize risk
        • Route planning: minimize distance, minimize fuel, minimize time
        """
    )
]
