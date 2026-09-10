%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a6).
ptarc(p2,t5,a1).
ptarcb(p4,t2,a0,a14).
ptarc(p5,t6,a11).
ptarc(p5,t7,a11).
ptarc(p6,t1,a1).
ptarc(p7,t3,a11).
ptarc(p9,t0,a14).
ptarc(p9,t0,a0).
ptarcb(p9,t0,a2,a4).
tparc(t0,p4,a0).
tparc(t0,p8,a14).
tparcb(t0,p8,a2,a4).
tparc(t1,p2,a1).
tparcb(t2,p3,a0,a14).
tparc(t3,p5,a11).
tparc(t4,p6,a6).
tparc(t5,p7,a1).
tparc(t6,p5,a11).
tparc(t7,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p5,a11,0).
holdsbonds(p4,a0,a14,0).
holdsbonds(p9,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
