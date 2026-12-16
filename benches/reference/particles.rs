// Reference for benches/particles.train. Build with: rustc -O -C overflow-checks=on
#[derive(Clone, Copy)]
struct Particle {
    x: i64,
    y: i64,
    vx: i64,
    vy: i64,
}

enum Wall {
    Clear,
    Left,
    Right,
    Floor(i64),
}

struct Pair<T> {
    a: T,
    b: T,
}

fn pick<T>(p: Pair<T>, first: bool) -> T {
    if first { p.a } else { p.b }
}

fn hit(x: i64, y: i64, vy: i64) -> Wall {
    if x < 0 {
        Wall::Left
    } else if x > 10000 {
        Wall::Right
    } else if y < 0 {
        Wall::Floor(vy)
    } else {
        Wall::Clear
    }
}

impl Particle {
    fn step(&mut self) -> i64 {
        self.x += self.vx;
        self.y += self.vy;
        self.vy -= 1;
        match hit(self.x, self.y, self.vy) {
            Wall::Clear => 0,
            Wall::Left => {
                self.x = 0;
                self.vx = 0 - self.vx;
                1
            }
            Wall::Right => {
                self.x = 10000;
                self.vx = 0 - self.vx;
                2
            }
            Wall::Floor(v) => {
                self.y = 0;
                self.vy = pick(Pair { a: 0 - v, b: 50 }, v > -50);
                3
            }
        }
    }
}

fn main() {
    let ticks: i64 = std::hint::black_box(20000);
    let mut ps = [Particle { x: 0, y: 0, vx: 0, vy: 0 }; 1000];
    for i in 0..ps.len() {
        let k = i as i64;
        ps[i] = Particle { x: k * 10, y: k % 97, vx: k % 13 - 6, vy: k % 7 };
    }
    let mut checksum: i64 = 0;
    let mut t: i64 = 0;
    while t < ticks {
        for i in 0..ps.len() {
            checksum += ps[i].step();
        }
        t += 1;
    }
    for p in ps {
        checksum += p.x + p.y;
    }
    println!("particles checksum = {}", checksum);
}
