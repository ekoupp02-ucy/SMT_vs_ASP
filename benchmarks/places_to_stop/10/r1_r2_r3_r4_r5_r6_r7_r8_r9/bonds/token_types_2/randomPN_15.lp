%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t1,a0).
ptarc(p0,t6,a0).
ptarc(p0,t6,a1).
ptarc(p0,t7,a1).
ptarcb(p4,t0,a0,a1).
ptarcb(p5,t2,a0,a1).
ptarc(p6,t5,a1).
ptarc(p7,t4,a1).
ptarcb(p8,t3,a0,a1).
ptarc(p9,t8,a1).
tparcb(t0,p2,a0,a1).
tparc(t1,p1,a0).
tparc(t1,p7,a1).
tparcb(t2,p3,a0,a1).
tparcb(t3,p9,a0,a1).
tparc(t4,p5,a1).
tparc(t5,p3,a1).
tparc(t6,p1,a1).
tparc(t6,p1,a0).
tparc(t7,p8,a1).
tparc(t8,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
