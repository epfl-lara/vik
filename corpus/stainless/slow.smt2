; origin: Stainless solver session for list append associativity with sets encoded as Boolean arrays
; original path: slow.smt2
; license: unspecified in the supplied session
; statuses from Z3 4.13.0
(set-logic QF_AUFDTLIA)
(set-option :produce-models true)

(declare-fun v_start!0 () Bool)

(assert v_start!0)

(declare-fun v_tp!0 () Bool)

(assert (=> v_start!0 (= v_tp!0 true)))

(declare-fun v_tp!1 () Bool)

(assert (=> v_start!0 (= v_tp!1 true)))

(declare-fun v_tp!2 () Bool)

(assert (=> v_start!0 (= v_tp!2 true)))

(declare-datatypes ((v_Unit!0 0))(
  ( (v_Unit!1) )
))
(declare-fun v_lt!0 () v_Unit!0)

(declare-datatypes ((v_A!0 0))(
  ( (v_A!1 (v_val!0 Int)) )
))
(declare-datatypes ((v_List!0 0))(
  ( (v_Cons!0 (v_h!0 v_A!0) (v_t!0 v_List!0)) (v_Nil!0) )
))
(declare-fun v_appendAssoc!0 (v_List!0 v_List!0 v_List!0) v_Unit!0)

(declare-fun v_l!0 () v_List!0)

(declare-fun v_lt!1 () v_List!0)

(declare-fun v_tl!0 () v_List!0)

(assert (=> v_start!0 (= v_lt!0 (v_appendAssoc!0 v_l!0 v_lt!1 v_tl!0))))

(declare-fun v_x!0 () v_A!0)

(assert (=> v_start!0 (= v_lt!1 (v_Cons!0 v_x!0 v_Nil!0))))

(declare-fun v___!0 (v_List!0 v_List!0) v_List!0)

(assert (=> v_start!0 (not (= (v___!0 (v___!0 v_l!0 v_lt!1) v_tl!0) (v___!0 v_l!0 (v_Cons!0 v_x!0 v_tl!0))))))

(assert (=> v_start!0 v_tp!0))

(assert (=> v_start!0 v_tp!1))

(assert (=> v_start!0 v_tp!2))

(declare-fun v_bs!0 () Bool)

(assert (= v_bs!0 v_start!0))

(set-info :status unsat)
(check-sat-assuming ((not v_start!0)))

(set-info :status sat)
(check-sat-assuming ())

(get-model)

(declare-fun v_d!0 () Bool)

(assert (=> v_d!0 (= (v___!0 (v___!0 v_l!0 v_lt!1) v_tl!0) (v___!0 v_l!0 (v___!0 v_lt!1 v_tl!0)))))

(declare-fun v_lt!2 () v_Unit!0)

(declare-fun v_choose!0 (v_List!0 v_List!0 v_List!0) v_Unit!0)

(assert (=> v_d!0 (= v_lt!2 (v_choose!0 v_l!0 v_lt!1 v_tl!0))))

(assert (=> v_d!0 (= (v_appendAssoc!0 v_l!0 v_lt!1 v_tl!0) v_lt!2)))

(declare-fun v_bs!1 () Bool)

(assert (= v_bs!1 v_d!0))

(assert (=> v_start!0 v_d!0))

(declare-fun v_b!0 () Bool)

(declare-fun v_e!0 () v_List!0)

(assert (=> v_b!0 (= v_e!0 v_tl!0)))

(declare-fun v_b!1 () Bool)

(assert (=> v_b!1 (= v_e!0 (v_Cons!0 (v_h!0 (v___!0 v_l!0 v_lt!1)) (v___!0 (v_t!0 (v___!0 v_l!0 v_lt!1)) v_tl!0)))))

(declare-fun v_d!1 () Bool)

(declare-fun v_e!1 () Bool)

(assert (=> v_d!1 v_e!1))

(declare-fun v_b!2 () Bool)

(assert (=> v_d!1 (=> (not v_b!2) (not v_e!1))))

(assert (=> v_d!1 (= (v___!0 (v___!0 v_l!0 v_lt!1) v_tl!0) v_e!0)))

(declare-fun v_b!3 () Bool)

(assert (=> v_b!2 (=> (not v_b!3) (not v_e!1))))

(assert (=> v_b!3 (= v_e!1 (or (not (= v_tl!0 v_Nil!0)) (= v_e!0 (v___!0 v_l!0 v_lt!1))))))

(declare-fun v_content!0 (v_List!0) (Array v_A!0 Bool))

(assert (= v_b!2 (and v_d!1 (= (v_content!0 v_e!0) ((_ map or) (v_content!0 (v___!0 v_l!0 v_lt!1)) (v_content!0 v_tl!0))))))

(assert (= v_b!1 (and v_d!1 (not ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1))))))

(assert (= v_b!0 (and v_d!1 ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1)))))

(declare-fun v_size!0 (v_List!0) Int)

(assert (= v_b!3 (and v_b!2 (= (v_size!0 v_e!0) (+ (v_size!0 (v___!0 v_l!0 v_lt!1)) (v_size!0 v_tl!0))))))

(assert (=> v_start!0 v_d!1))

(declare-fun v_b!4 () Bool)

(declare-fun v_e!2 () v_List!0)

(assert (=> v_b!4 (= v_e!2 v_lt!1)))

(declare-fun v_b!5 () Bool)

(assert (=> v_b!5 (= v_e!2 (v_Cons!0 (v_h!0 v_l!0) (v___!0 (v_t!0 v_l!0) v_lt!1)))))

(declare-fun v_d!2 () Bool)

(declare-fun v_e!3 () Bool)

(assert (=> v_d!2 v_e!3))

(declare-fun v_b!6 () Bool)

(assert (=> v_d!2 (=> (not v_b!6) (not v_e!3))))

(assert (=> v_d!2 (= (v___!0 v_l!0 v_lt!1) v_e!2)))

(declare-fun v_b!7 () Bool)

(assert (=> v_b!6 (=> (not v_b!7) (not v_e!3))))

(assert (=> v_b!7 (= v_e!3 (or (not (= v_lt!1 v_Nil!0)) (= v_e!2 v_l!0)))))

(assert (= v_b!6 (and v_d!2 (= (v_content!0 v_e!2) ((_ map or) (v_content!0 v_l!0) (v_content!0 v_lt!1))))))

(assert (= v_b!5 (and v_d!2 (not ((_ is v_Nil!0) v_l!0)))))

(assert (= v_b!4 (and v_d!2 ((_ is v_Nil!0) v_l!0))))

(assert (= v_b!7 (and v_b!6 (= (v_size!0 v_e!2) (+ (v_size!0 v_l!0) (v_size!0 v_lt!1))))))

(assert (=> v_start!0 v_d!2))

(declare-fun v_b!8 () Bool)

(declare-fun v_e!4 () v_List!0)

(assert (=> v_b!8 (= v_e!4 (v_Cons!0 v_x!0 v_tl!0))))

(declare-fun v_b!9 () Bool)

(assert (=> v_b!9 (= v_e!4 (v_Cons!0 (v_h!0 v_l!0) (v___!0 (v_t!0 v_l!0) (v_Cons!0 v_x!0 v_tl!0))))))

(declare-fun v_d!3 () Bool)

(declare-fun v_e!5 () Bool)

(assert (=> v_d!3 v_e!5))

(declare-fun v_b!10 () Bool)

(assert (=> v_d!3 (=> (not v_b!10) (not v_e!5))))

(assert (=> v_d!3 (= (v___!0 v_l!0 (v_Cons!0 v_x!0 v_tl!0)) v_e!4)))

(declare-fun v_b!11 () Bool)

(assert (=> v_b!10 (=> (not v_b!11) (not v_e!5))))

(assert (=> v_b!11 (= v_e!5 (or (not (= (v_Cons!0 v_x!0 v_tl!0) v_Nil!0)) (= v_e!4 v_l!0)))))

(assert (= v_b!10 (and v_d!3 (= (v_content!0 v_e!4) ((_ map or) (v_content!0 v_l!0) (v_content!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (= v_b!9 (and v_d!3 (not ((_ is v_Nil!0) v_l!0)))))

(assert (= v_b!8 (and v_d!3 ((_ is v_Nil!0) v_l!0))))

(assert (= v_b!11 (and v_b!10 (= (v_size!0 v_e!4) (+ (v_size!0 v_l!0) (v_size!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (=> v_start!0 v_d!3))

(set-info :status unsat)
(check-sat-assuming ((not v_d!0) (not v_b!1) (not v_d!1) (not v_b!2) (not v_b!5) (not v_d!2) (not v_b!6) (not v_b!9) (not v_d!3) (not v_b!10)))

(set-info :status sat)
(check-sat-assuming ())

(assert (=> v_d!0 v_d!1))

(assert (=> v_d!0 v_d!2))

(declare-fun v_b!12 () Bool)

(declare-fun v_e!6 () v_List!0)

(assert (=> v_b!12 (= v_e!6 (v___!0 v_lt!1 v_tl!0))))

(declare-fun v_b!13 () Bool)

(assert (=> v_b!13 (= v_e!6 (v_Cons!0 (v_h!0 v_l!0) (v___!0 (v_t!0 v_l!0) (v___!0 v_lt!1 v_tl!0))))))

(declare-fun v_d!4 () Bool)

(declare-fun v_e!7 () Bool)

(assert (=> v_d!4 v_e!7))

(declare-fun v_b!14 () Bool)

(assert (=> v_d!4 (=> (not v_b!14) (not v_e!7))))

(assert (=> v_d!4 (= (v___!0 v_l!0 (v___!0 v_lt!1 v_tl!0)) v_e!6)))

(declare-fun v_b!15 () Bool)

(assert (=> v_b!14 (=> (not v_b!15) (not v_e!7))))

(assert (=> v_b!15 (= v_e!7 (or (not (= (v___!0 v_lt!1 v_tl!0) v_Nil!0)) (= v_e!6 v_l!0)))))

(assert (= v_b!14 (and v_d!4 (= (v_content!0 v_e!6) ((_ map or) (v_content!0 v_l!0) (v_content!0 (v___!0 v_lt!1 v_tl!0)))))))

(assert (= v_b!13 (and v_d!4 (not ((_ is v_Nil!0) v_l!0)))))

(assert (= v_b!12 (and v_d!4 ((_ is v_Nil!0) v_l!0))))

(assert (= v_b!15 (and v_b!14 (= (v_size!0 v_e!6) (+ (v_size!0 v_l!0) (v_size!0 (v___!0 v_lt!1 v_tl!0)))))))

(assert (=> v_d!0 v_d!4))

(declare-fun v_b!16 () Bool)

(declare-fun v_e!8 () v_List!0)

(assert (=> v_b!16 (= v_e!8 v_tl!0)))

(declare-fun v_b!17 () Bool)

(assert (=> v_b!17 (= v_e!8 (v_Cons!0 (v_h!0 v_lt!1) (v___!0 (v_t!0 v_lt!1) v_tl!0)))))

(declare-fun v_d!5 () Bool)

(declare-fun v_e!9 () Bool)

(assert (=> v_d!5 v_e!9))

(declare-fun v_b!18 () Bool)

(assert (=> v_d!5 (=> (not v_b!18) (not v_e!9))))

(assert (=> v_d!5 (= (v___!0 v_lt!1 v_tl!0) v_e!8)))

(declare-fun v_b!19 () Bool)

(assert (=> v_b!18 (=> (not v_b!19) (not v_e!9))))

(assert (=> v_b!19 (= v_e!9 (or (not (= v_tl!0 v_Nil!0)) (= v_e!8 v_lt!1)))))

(assert (= v_b!18 (and v_d!5 (= (v_content!0 v_e!8) ((_ map or) (v_content!0 v_lt!1) (v_content!0 v_tl!0))))))

(assert (= v_b!17 (and v_d!5 (not ((_ is v_Nil!0) v_lt!1)))))

(assert (= v_b!16 (and v_d!5 ((_ is v_Nil!0) v_lt!1))))

(assert (= v_b!19 (and v_b!18 (= (v_size!0 v_e!8) (+ (v_size!0 v_lt!1) (v_size!0 v_tl!0))))))

(assert (=> v_d!0 v_d!5))

(declare-fun v_d!6 () Bool)

(declare-fun v_b_free!0 () Bool)

(declare-fun v_b_next!0 () Bool)

(assert (=> v_d!6 (= v_b_free!0 (not v_b_next!0))))

(declare-fun v_tp!3 () Bool)

(declare-fun v_b_and!0 () Bool)

(assert (=> v_d!6 (= v_tp!3 v_b_and!0)))

(assert (=> v_d!6 (= (v___!0 (v___!0 v_l!0 v_lt!1) v_tl!0) (v___!0 v_l!0 (v___!0 v_lt!1 v_tl!0)))))

(assert (=> v_d!6 true))

(declare-fun v_uc!0 () v_Unit!0)

(declare-fun v_dynLambda!0 (Int v_List!0 v_List!0 v_List!0) v_Unit!0)

(declare-fun v___8!0 () Int)

(assert (=> v_d!6 (= v_uc!0 (v_dynLambda!0 v___8!0 v_l!0 v_lt!1 v_tl!0))))

(assert (=> v_d!6 v_tp!3))

(assert (=> v_d!6 (= (v_choose!0 v_l!0 v_lt!1 v_tl!0) v_uc!0)))

(declare-fun v_b_lambda!0 () Bool)

(assert (=> (not v_b_lambda!0) (not v_d!6)))

(declare-fun v_t!1 () Bool)

(declare-fun v_tb!0 () Bool)

(assert (=> (and v_d!6 (= v___8!0 v___8!0) v_t!1) v_tb!0))

(declare-fun v_result!0 () Bool)

(assert (=> v_tb!0 (= v_result!0 true)))

(assert (=> v_d!6 v_t!1))

(declare-fun v_b_and!1 () Bool)

(assert (= v_b_and!0 (and (=> v_t!1 v_result!0) v_b_and!1)))

(declare-fun v_m!0 () Bool)

(assert (=> v_d!6 v_m!0))

(assert (=> v_d!0 v_d!6))

(declare-fun v_b!20 () Bool)

(declare-fun v_e!10 () v_List!0)

(assert (=> v_b!20 (= v_e!10 v_tl!0)))

(declare-fun v_b!21 () Bool)

(assert (=> v_b!21 (= v_e!10 (v_Cons!0 (v_h!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) (v___!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) v_tl!0)))))

(declare-fun v_d!7 () Bool)

(declare-fun v_e!11 () Bool)

(assert (=> v_d!7 v_e!11))

(declare-fun v_b!22 () Bool)

(assert (=> v_d!7 (=> (not v_b!22) (not v_e!11))))

(assert (=> v_d!7 (= (v___!0 (v_t!0 (v___!0 v_l!0 v_lt!1)) v_tl!0) v_e!10)))

(declare-fun v_b!23 () Bool)

(assert (=> v_b!22 (=> (not v_b!23) (not v_e!11))))

(assert (=> v_b!23 (= v_e!11 (or (not (= v_tl!0 v_Nil!0)) (= v_e!10 (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(assert (= v_b!22 (and v_d!7 (= (v_content!0 v_e!10) ((_ map or) (v_content!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) (v_content!0 v_tl!0))))))

(assert (= v_b!21 (and v_d!7 (not ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(assert (= v_b!20 (and v_d!7 ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1))))))

(assert (= v_b!23 (and v_b!22 (= (v_size!0 v_e!10) (+ (v_size!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) (v_size!0 v_tl!0))))))

(assert (=> v_b!1 v_d!7))

(declare-fun v_b!24 () Bool)

(declare-fun v_e!12 () (Array v_A!0 Bool))

(assert (=> v_b!24 (= v_e!12 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!25 () Bool)

(assert (=> v_b!25 (= v_e!12 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!0) true) (v_content!0 (v_t!0 v_e!0))))))

(declare-fun v_d!8 () Bool)

(assert (=> v_d!8 (= (v_content!0 v_e!0) v_e!12)))

(assert (= v_b!25 (and v_d!8 (not ((_ is v_Nil!0) v_e!0)))))

(assert (= v_b!24 (and v_d!8 ((_ is v_Nil!0) v_e!0))))

(declare-fun v_m!1 () Bool)

(assert (=> v_b!25 v_m!1))

(declare-fun v_rd!0 () Bool)

(assert (=> v_b!25 v_rd!0))

(declare-fun v_rd!1 () Bool)

(assert (=> v_b!25 v_rd!1))

(assert (=> v_d!1 v_d!8))

(declare-fun v_b!26 () Bool)

(declare-fun v_e!13 () (Array v_A!0 Bool))

(assert (=> v_b!26 (= v_e!13 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!27 () Bool)

(assert (=> v_b!27 (= v_e!13 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v___!0 v_l!0 v_lt!1)) true) (v_content!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(declare-fun v_d!9 () Bool)

(assert (=> v_d!9 (= (v_content!0 (v___!0 v_l!0 v_lt!1)) v_e!13)))

(assert (= v_b!27 (and v_d!9 (not ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1))))))

(assert (= v_b!26 (and v_d!9 ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1)))))

(declare-fun v_m!2 () Bool)

(assert (=> v_b!27 v_m!2))

(declare-fun v_rd!2 () Bool)

(assert (=> v_b!27 v_rd!2))

(declare-fun v_rd!3 () Bool)

(assert (=> v_b!27 v_rd!3))

(assert (=> v_d!1 v_d!9))

(declare-fun v_b!28 () Bool)

(declare-fun v_e!14 () (Array v_A!0 Bool))

(assert (=> v_b!28 (= v_e!14 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!29 () Bool)

(assert (=> v_b!29 (= v_e!14 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_tl!0) true) (v_content!0 (v_t!0 v_tl!0))))))

(declare-fun v_d!10 () Bool)

(assert (=> v_d!10 (= (v_content!0 v_tl!0) v_e!14)))

(assert (= v_b!29 (and v_d!10 (not ((_ is v_Nil!0) v_tl!0)))))

(assert (= v_b!28 (and v_d!10 ((_ is v_Nil!0) v_tl!0))))

(declare-fun v_m!3 () Bool)

(assert (=> v_b!29 v_m!3))

(declare-fun v_rd!4 () Bool)

(assert (=> v_b!29 v_rd!4))

(declare-fun v_rd!5 () Bool)

(assert (=> v_b!29 v_rd!5))

(assert (=> v_d!1 v_d!10))

(declare-fun v_b!30 () Bool)

(declare-fun v_e!15 () Int)

(assert (=> v_b!30 (= v_e!15 0)))

(declare-fun v_b!31 () Bool)

(assert (=> v_b!31 (= v_e!15 (+ 1 (v_size!0 (v_t!0 v_e!0))))))

(declare-fun v_d!11 () Bool)

(assert (=> v_d!11 (>= v_e!15 0)))

(assert (=> v_d!11 (= (v_size!0 v_e!0) v_e!15)))

(assert (= v_b!31 (and v_d!11 (not ((_ is v_Nil!0) v_e!0)))))

(assert (= v_b!30 (and v_d!11 ((_ is v_Nil!0) v_e!0))))

(assert (=> v_b!2 v_d!11))

(declare-fun v_b!32 () Bool)

(declare-fun v_e!16 () Int)

(assert (=> v_b!32 (= v_e!16 0)))

(declare-fun v_b!33 () Bool)

(assert (=> v_b!33 (= v_e!16 (+ 1 (v_size!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(declare-fun v_d!12 () Bool)

(assert (=> v_d!12 (>= v_e!16 0)))

(assert (=> v_d!12 (= (v_size!0 (v___!0 v_l!0 v_lt!1)) v_e!16)))

(assert (= v_b!33 (and v_d!12 (not ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1))))))

(assert (= v_b!32 (and v_d!12 ((_ is v_Nil!0) (v___!0 v_l!0 v_lt!1)))))

(assert (=> v_b!2 v_d!12))

(declare-fun v_b!34 () Bool)

(declare-fun v_e!17 () Int)

(assert (=> v_b!34 (= v_e!17 0)))

(declare-fun v_b!35 () Bool)

(assert (=> v_b!35 (= v_e!17 (+ 1 (v_size!0 (v_t!0 v_tl!0))))))

(declare-fun v_d!13 () Bool)

(assert (=> v_d!13 (>= v_e!17 0)))

(assert (=> v_d!13 (= (v_size!0 v_tl!0) v_e!17)))

(assert (= v_b!35 (and v_d!13 (not ((_ is v_Nil!0) v_tl!0)))))

(assert (= v_b!34 (and v_d!13 ((_ is v_Nil!0) v_tl!0))))

(assert (=> v_b!2 v_d!13))

(declare-fun v_b!36 () Bool)

(declare-fun v_e!18 () v_List!0)

(assert (=> v_b!36 (= v_e!18 v_lt!1)))

(declare-fun v_b!37 () Bool)

(assert (=> v_b!37 (= v_e!18 (v_Cons!0 (v_h!0 (v_t!0 v_l!0)) (v___!0 (v_t!0 (v_t!0 v_l!0)) v_lt!1)))))

(declare-fun v_d!14 () Bool)

(declare-fun v_e!19 () Bool)

(assert (=> v_d!14 v_e!19))

(declare-fun v_b!38 () Bool)

(assert (=> v_d!14 (=> (not v_b!38) (not v_e!19))))

(assert (=> v_d!14 (= (v___!0 (v_t!0 v_l!0) v_lt!1) v_e!18)))

(declare-fun v_b!39 () Bool)

(assert (=> v_b!38 (=> (not v_b!39) (not v_e!19))))

(assert (=> v_b!39 (= v_e!19 (or (not (= v_lt!1 v_Nil!0)) (= v_e!18 (v_t!0 v_l!0))))))

(assert (= v_b!38 (and v_d!14 (= (v_content!0 v_e!18) ((_ map or) (v_content!0 (v_t!0 v_l!0)) (v_content!0 v_lt!1))))))

(assert (= v_b!37 (and v_d!14 (not ((_ is v_Nil!0) (v_t!0 v_l!0))))))

(assert (= v_b!36 (and v_d!14 ((_ is v_Nil!0) (v_t!0 v_l!0)))))

(assert (= v_b!39 (and v_b!38 (= (v_size!0 v_e!18) (+ (v_size!0 (v_t!0 v_l!0)) (v_size!0 v_lt!1))))))

(assert (=> v_b!5 v_d!14))

(declare-fun v_b!40 () Bool)

(declare-fun v_e!20 () (Array v_A!0 Bool))

(assert (=> v_b!40 (= v_e!20 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!41 () Bool)

(assert (=> v_b!41 (= v_e!20 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!2) true) (v_content!0 (v_t!0 v_e!2))))))

(declare-fun v_d!15 () Bool)

(assert (=> v_d!15 (= (v_content!0 v_e!2) v_e!20)))

(assert (= v_b!41 (and v_d!15 (not ((_ is v_Nil!0) v_e!2)))))

(assert (= v_b!40 (and v_d!15 ((_ is v_Nil!0) v_e!2))))

(declare-fun v_m!4 () Bool)

(assert (=> v_b!41 v_m!4))

(declare-fun v_rd!6 () Bool)

(assert (=> v_b!41 v_rd!6))

(declare-fun v_rd!7 () Bool)

(assert (=> v_b!41 v_rd!7))

(assert (=> v_d!2 v_d!15))

(declare-fun v_b!42 () Bool)

(declare-fun v_e!21 () (Array v_A!0 Bool))

(assert (=> v_b!42 (= v_e!21 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!43 () Bool)

(assert (=> v_b!43 (= v_e!21 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_l!0) true) (v_content!0 (v_t!0 v_l!0))))))

(declare-fun v_d!16 () Bool)

(assert (=> v_d!16 (= (v_content!0 v_l!0) v_e!21)))

(assert (= v_b!43 (and v_d!16 (not ((_ is v_Nil!0) v_l!0)))))

(assert (= v_b!42 (and v_d!16 ((_ is v_Nil!0) v_l!0))))

(declare-fun v_m!5 () Bool)

(assert (=> v_b!43 v_m!5))

(declare-fun v_rd!8 () Bool)

(assert (=> v_b!43 v_rd!8))

(declare-fun v_rd!9 () Bool)

(assert (=> v_b!43 v_rd!9))

(assert (=> v_d!2 v_d!16))

(declare-fun v_b!44 () Bool)

(declare-fun v_e!22 () (Array v_A!0 Bool))

(assert (=> v_b!44 (= v_e!22 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!45 () Bool)

(assert (=> v_b!45 (= v_e!22 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_lt!1) true) (v_content!0 (v_t!0 v_lt!1))))))

(declare-fun v_d!17 () Bool)

(assert (=> v_d!17 (= (v_content!0 v_lt!1) v_e!22)))

(assert (= v_b!45 (and v_d!17 (not ((_ is v_Nil!0) v_lt!1)))))

(assert (= v_b!44 (and v_d!17 ((_ is v_Nil!0) v_lt!1))))

(declare-fun v_m!6 () Bool)

(assert (=> v_b!45 v_m!6))

(declare-fun v_rd!10 () Bool)

(assert (=> v_b!45 v_rd!10))

(declare-fun v_rd!11 () Bool)

(assert (=> v_b!45 v_rd!11))

(assert (=> v_d!2 v_d!17))

(declare-fun v_b!46 () Bool)

(declare-fun v_e!23 () Int)

(assert (=> v_b!46 (= v_e!23 0)))

(declare-fun v_b!47 () Bool)

(assert (=> v_b!47 (= v_e!23 (+ 1 (v_size!0 (v_t!0 v_e!2))))))

(declare-fun v_d!18 () Bool)

(assert (=> v_d!18 (>= v_e!23 0)))

(assert (=> v_d!18 (= (v_size!0 v_e!2) v_e!23)))

(assert (= v_b!47 (and v_d!18 (not ((_ is v_Nil!0) v_e!2)))))

(assert (= v_b!46 (and v_d!18 ((_ is v_Nil!0) v_e!2))))

(assert (=> v_b!6 v_d!18))

(declare-fun v_b!48 () Bool)

(declare-fun v_e!24 () Int)

(assert (=> v_b!48 (= v_e!24 0)))

(declare-fun v_b!49 () Bool)

(assert (=> v_b!49 (= v_e!24 (+ 1 (v_size!0 (v_t!0 v_l!0))))))

(declare-fun v_d!19 () Bool)

(assert (=> v_d!19 (>= v_e!24 0)))

(assert (=> v_d!19 (= (v_size!0 v_l!0) v_e!24)))

(assert (= v_b!49 (and v_d!19 (not ((_ is v_Nil!0) v_l!0)))))

(assert (= v_b!48 (and v_d!19 ((_ is v_Nil!0) v_l!0))))

(assert (=> v_b!6 v_d!19))

(declare-fun v_b!50 () Bool)

(declare-fun v_e!25 () Int)

(assert (=> v_b!50 (= v_e!25 0)))

(declare-fun v_b!51 () Bool)

(assert (=> v_b!51 (= v_e!25 (+ 1 (v_size!0 (v_t!0 v_lt!1))))))

(declare-fun v_d!20 () Bool)

(assert (=> v_d!20 (>= v_e!25 0)))

(assert (=> v_d!20 (= (v_size!0 v_lt!1) v_e!25)))

(assert (= v_b!51 (and v_d!20 (not ((_ is v_Nil!0) v_lt!1)))))

(assert (= v_b!50 (and v_d!20 ((_ is v_Nil!0) v_lt!1))))

(assert (=> v_b!6 v_d!20))

(declare-fun v_b!52 () Bool)

(declare-fun v_e!26 () v_List!0)

(assert (=> v_b!52 (= v_e!26 (v_Cons!0 v_x!0 v_tl!0))))

(declare-fun v_b!53 () Bool)

(assert (=> v_b!53 (= v_e!26 (v_Cons!0 (v_h!0 (v_t!0 v_l!0)) (v___!0 (v_t!0 (v_t!0 v_l!0)) (v_Cons!0 v_x!0 v_tl!0))))))

(declare-fun v_d!21 () Bool)

(declare-fun v_e!27 () Bool)

(assert (=> v_d!21 v_e!27))

(declare-fun v_b!54 () Bool)

(assert (=> v_d!21 (=> (not v_b!54) (not v_e!27))))

(assert (=> v_d!21 (= (v___!0 (v_t!0 v_l!0) (v_Cons!0 v_x!0 v_tl!0)) v_e!26)))

(declare-fun v_b!55 () Bool)

(assert (=> v_b!54 (=> (not v_b!55) (not v_e!27))))

(assert (=> v_b!55 (= v_e!27 (or (not (= (v_Cons!0 v_x!0 v_tl!0) v_Nil!0)) (= v_e!26 (v_t!0 v_l!0))))))

(assert (= v_b!54 (and v_d!21 (= (v_content!0 v_e!26) ((_ map or) (v_content!0 (v_t!0 v_l!0)) (v_content!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (= v_b!53 (and v_d!21 (not ((_ is v_Nil!0) (v_t!0 v_l!0))))))

(assert (= v_b!52 (and v_d!21 ((_ is v_Nil!0) (v_t!0 v_l!0)))))

(assert (= v_b!55 (and v_b!54 (= (v_size!0 v_e!26) (+ (v_size!0 (v_t!0 v_l!0)) (v_size!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (=> v_b!9 v_d!21))

(declare-fun v_b!56 () Bool)

(declare-fun v_e!28 () (Array v_A!0 Bool))

(assert (=> v_b!56 (= v_e!28 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!57 () Bool)

(assert (=> v_b!57 (= v_e!28 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!4) true) (v_content!0 (v_t!0 v_e!4))))))

(declare-fun v_d!22 () Bool)

(assert (=> v_d!22 (= (v_content!0 v_e!4) v_e!28)))

(assert (= v_b!57 (and v_d!22 (not ((_ is v_Nil!0) v_e!4)))))

(assert (= v_b!56 (and v_d!22 ((_ is v_Nil!0) v_e!4))))

(declare-fun v_m!7 () Bool)

(assert (=> v_b!57 v_m!7))

(declare-fun v_rd!12 () Bool)

(assert (=> v_b!57 v_rd!12))

(declare-fun v_rd!13 () Bool)

(assert (=> v_b!57 v_rd!13))

(assert (=> v_d!3 v_d!22))

(assert (=> v_d!3 v_d!16))

(declare-fun v_b!58 () Bool)

(declare-fun v_e!29 () (Array v_A!0 Bool))

(assert (=> v_b!58 (= v_e!29 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!59 () Bool)

(assert (=> v_b!59 (= v_e!29 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_Cons!0 v_x!0 v_tl!0)) true) (v_content!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(declare-fun v_d!23 () Bool)

(assert (=> v_d!23 (= (v_content!0 (v_Cons!0 v_x!0 v_tl!0)) v_e!29)))

(assert (= v_b!59 (and v_d!23 (not ((_ is v_Nil!0) (v_Cons!0 v_x!0 v_tl!0))))))

(assert (= v_b!58 (and v_d!23 ((_ is v_Nil!0) (v_Cons!0 v_x!0 v_tl!0)))))

(declare-fun v_m!8 () Bool)

(assert (=> v_b!59 v_m!8))

(declare-fun v_rd!14 () Bool)

(assert (=> v_b!59 v_rd!14))

(declare-fun v_rd!15 () Bool)

(assert (=> v_b!59 v_rd!15))

(assert (=> v_d!3 v_d!23))

(declare-fun v_b!60 () Bool)

(declare-fun v_e!30 () Int)

(assert (=> v_b!60 (= v_e!30 0)))

(declare-fun v_b!61 () Bool)

(assert (=> v_b!61 (= v_e!30 (+ 1 (v_size!0 (v_t!0 v_e!4))))))

(declare-fun v_d!24 () Bool)

(assert (=> v_d!24 (>= v_e!30 0)))

(assert (=> v_d!24 (= (v_size!0 v_e!4) v_e!30)))

(assert (= v_b!61 (and v_d!24 (not ((_ is v_Nil!0) v_e!4)))))

(assert (= v_b!60 (and v_d!24 ((_ is v_Nil!0) v_e!4))))

(assert (=> v_b!10 v_d!24))

(assert (=> v_b!10 v_d!19))

(declare-fun v_b!62 () Bool)

(declare-fun v_e!31 () Int)

(assert (=> v_b!62 (= v_e!31 0)))

(declare-fun v_b!63 () Bool)

(assert (=> v_b!63 (= v_e!31 (+ 1 (v_size!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(declare-fun v_d!25 () Bool)

(assert (=> v_d!25 (>= v_e!31 0)))

(assert (=> v_d!25 (= (v_size!0 (v_Cons!0 v_x!0 v_tl!0)) v_e!31)))

(assert (= v_b!63 (and v_d!25 (not ((_ is v_Nil!0) (v_Cons!0 v_x!0 v_tl!0))))))

(assert (= v_b!62 (and v_d!25 ((_ is v_Nil!0) (v_Cons!0 v_x!0 v_tl!0)))))

(assert (=> v_b!10 v_d!25))

(declare-fun v_b_lambda!1 () Bool)

(assert (= v_b_lambda!0 (or (and v_d!6 v_b_free!0) v_b_lambda!1)))

(set-info :status unsat)
(check-sat-assuming ((not v_b!13) (not v_d!4) (not v_b!14) (not v_b!17) (not v_d!5) (not v_b!18) (not v_d!6) (not v_b!21) (not v_d!7) (not v_b!22) (not v_b!25) (not v_b!27) (not v_b!29) (not v_b!31) (not v_b!33) (not v_b!35) (not v_b!37) (not v_d!14) (not v_b!38) (not v_b!41) (not v_b!43) (not v_b!45) (not v_b!47) (not v_b!49) (not v_b!51) (not v_b!53) (not v_d!21) (not v_b!54) (not v_b!57) (not v_b!59) (not v_b!61) (not v_b!63) (not v_b_lambda!1) v_b_and!1 (not v_b_next!0)))

(set-info :status sat)
(check-sat-assuming (v_b_and!1 (not v_b_next!0)))

(declare-fun v_b!64 () Bool)

(declare-fun v_e!32 () v_List!0)

(assert (=> v_b!64 (= v_e!32 (v___!0 v_lt!1 v_tl!0))))

(declare-fun v_b!65 () Bool)

(assert (=> v_b!65 (= v_e!32 (v_Cons!0 (v_h!0 (v_t!0 v_l!0)) (v___!0 (v_t!0 (v_t!0 v_l!0)) (v___!0 v_lt!1 v_tl!0))))))

(declare-fun v_d!26 () Bool)

(declare-fun v_e!33 () Bool)

(assert (=> v_d!26 v_e!33))

(declare-fun v_b!66 () Bool)

(assert (=> v_d!26 (=> (not v_b!66) (not v_e!33))))

(assert (=> v_d!26 (= (v___!0 (v_t!0 v_l!0) (v___!0 v_lt!1 v_tl!0)) v_e!32)))

(declare-fun v_b!67 () Bool)

(assert (=> v_b!66 (=> (not v_b!67) (not v_e!33))))

(assert (=> v_b!67 (= v_e!33 (or (not (= (v___!0 v_lt!1 v_tl!0) v_Nil!0)) (= v_e!32 (v_t!0 v_l!0))))))

(assert (= v_b!66 (and v_d!26 (= (v_content!0 v_e!32) ((_ map or) (v_content!0 (v_t!0 v_l!0)) (v_content!0 (v___!0 v_lt!1 v_tl!0)))))))

(assert (= v_b!65 (and v_d!26 (not ((_ is v_Nil!0) (v_t!0 v_l!0))))))

(assert (= v_b!64 (and v_d!26 ((_ is v_Nil!0) (v_t!0 v_l!0)))))

(assert (= v_b!67 (and v_b!66 (= (v_size!0 v_e!32) (+ (v_size!0 (v_t!0 v_l!0)) (v_size!0 (v___!0 v_lt!1 v_tl!0)))))))

(assert (=> v_b!13 v_d!26))

(declare-fun v_b!68 () Bool)

(declare-fun v_e!34 () (Array v_A!0 Bool))

(assert (=> v_b!68 (= v_e!34 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!69 () Bool)

(assert (=> v_b!69 (= v_e!34 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!6) true) (v_content!0 (v_t!0 v_e!6))))))

(declare-fun v_d!27 () Bool)

(assert (=> v_d!27 (= (v_content!0 v_e!6) v_e!34)))

(assert (= v_b!69 (and v_d!27 (not ((_ is v_Nil!0) v_e!6)))))

(assert (= v_b!68 (and v_d!27 ((_ is v_Nil!0) v_e!6))))

(declare-fun v_m!9 () Bool)

(assert (=> v_b!69 v_m!9))

(declare-fun v_rd!16 () Bool)

(assert (=> v_b!69 v_rd!16))

(declare-fun v_rd!17 () Bool)

(assert (=> v_b!69 v_rd!17))

(assert (=> v_d!4 v_d!27))

(assert (=> v_d!4 v_d!16))

(declare-fun v_b!70 () Bool)

(declare-fun v_e!35 () (Array v_A!0 Bool))

(assert (=> v_b!70 (= v_e!35 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!71 () Bool)

(assert (=> v_b!71 (= v_e!35 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v___!0 v_lt!1 v_tl!0)) true) (v_content!0 (v_t!0 (v___!0 v_lt!1 v_tl!0)))))))

(declare-fun v_d!28 () Bool)

(assert (=> v_d!28 (= (v_content!0 (v___!0 v_lt!1 v_tl!0)) v_e!35)))

(assert (= v_b!71 (and v_d!28 (not ((_ is v_Nil!0) (v___!0 v_lt!1 v_tl!0))))))

(assert (= v_b!70 (and v_d!28 ((_ is v_Nil!0) (v___!0 v_lt!1 v_tl!0)))))

(declare-fun v_m!10 () Bool)

(assert (=> v_b!71 v_m!10))

(declare-fun v_rd!18 () Bool)

(assert (=> v_b!71 v_rd!18))

(declare-fun v_rd!19 () Bool)

(assert (=> v_b!71 v_rd!19))

(assert (=> v_d!4 v_d!28))

(declare-fun v_b!72 () Bool)

(declare-fun v_e!36 () Int)

(assert (=> v_b!72 (= v_e!36 0)))

(declare-fun v_b!73 () Bool)

(assert (=> v_b!73 (= v_e!36 (+ 1 (v_size!0 (v_t!0 v_e!6))))))

(declare-fun v_d!29 () Bool)

(assert (=> v_d!29 (>= v_e!36 0)))

(assert (=> v_d!29 (= (v_size!0 v_e!6) v_e!36)))

(assert (= v_b!73 (and v_d!29 (not ((_ is v_Nil!0) v_e!6)))))

(assert (= v_b!72 (and v_d!29 ((_ is v_Nil!0) v_e!6))))

(assert (=> v_b!14 v_d!29))

(assert (=> v_b!14 v_d!19))

(declare-fun v_b!74 () Bool)

(declare-fun v_e!37 () Int)

(assert (=> v_b!74 (= v_e!37 0)))

(declare-fun v_b!75 () Bool)

(assert (=> v_b!75 (= v_e!37 (+ 1 (v_size!0 (v_t!0 (v___!0 v_lt!1 v_tl!0)))))))

(declare-fun v_d!30 () Bool)

(assert (=> v_d!30 (>= v_e!37 0)))

(assert (=> v_d!30 (= (v_size!0 (v___!0 v_lt!1 v_tl!0)) v_e!37)))

(assert (= v_b!75 (and v_d!30 (not ((_ is v_Nil!0) (v___!0 v_lt!1 v_tl!0))))))

(assert (= v_b!74 (and v_d!30 ((_ is v_Nil!0) (v___!0 v_lt!1 v_tl!0)))))

(assert (=> v_b!14 v_d!30))

(declare-fun v_b!76 () Bool)

(declare-fun v_e!38 () v_List!0)

(assert (=> v_b!76 (= v_e!38 v_tl!0)))

(declare-fun v_b!77 () Bool)

(assert (=> v_b!77 (= v_e!38 (v_Cons!0 (v_h!0 (v_t!0 v_lt!1)) (v___!0 (v_t!0 (v_t!0 v_lt!1)) v_tl!0)))))

(declare-fun v_d!31 () Bool)

(declare-fun v_e!39 () Bool)

(assert (=> v_d!31 v_e!39))

(declare-fun v_b!78 () Bool)

(assert (=> v_d!31 (=> (not v_b!78) (not v_e!39))))

(assert (=> v_d!31 (= (v___!0 (v_t!0 v_lt!1) v_tl!0) v_e!38)))

(declare-fun v_b!79 () Bool)

(assert (=> v_b!78 (=> (not v_b!79) (not v_e!39))))

(assert (=> v_b!79 (= v_e!39 (or (not (= v_tl!0 v_Nil!0)) (= v_e!38 (v_t!0 v_lt!1))))))

(assert (= v_b!78 (and v_d!31 (= (v_content!0 v_e!38) ((_ map or) (v_content!0 (v_t!0 v_lt!1)) (v_content!0 v_tl!0))))))

(assert (= v_b!77 (and v_d!31 (not ((_ is v_Nil!0) (v_t!0 v_lt!1))))))

(assert (= v_b!76 (and v_d!31 ((_ is v_Nil!0) (v_t!0 v_lt!1)))))

(assert (= v_b!79 (and v_b!78 (= (v_size!0 v_e!38) (+ (v_size!0 (v_t!0 v_lt!1)) (v_size!0 v_tl!0))))))

(assert (=> v_b!17 v_d!31))

(declare-fun v_b!80 () Bool)

(declare-fun v_e!40 () (Array v_A!0 Bool))

(assert (=> v_b!80 (= v_e!40 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!81 () Bool)

(assert (=> v_b!81 (= v_e!40 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!8) true) (v_content!0 (v_t!0 v_e!8))))))

(declare-fun v_d!32 () Bool)

(assert (=> v_d!32 (= (v_content!0 v_e!8) v_e!40)))

(assert (= v_b!81 (and v_d!32 (not ((_ is v_Nil!0) v_e!8)))))

(assert (= v_b!80 (and v_d!32 ((_ is v_Nil!0) v_e!8))))

(declare-fun v_m!11 () Bool)

(assert (=> v_b!81 v_m!11))

(declare-fun v_rd!20 () Bool)

(assert (=> v_b!81 v_rd!20))

(declare-fun v_rd!21 () Bool)

(assert (=> v_b!81 v_rd!21))

(assert (=> v_d!5 v_d!32))

(assert (=> v_d!5 v_d!17))

(assert (=> v_d!5 v_d!10))

(declare-fun v_b!82 () Bool)

(declare-fun v_e!41 () Int)

(assert (=> v_b!82 (= v_e!41 0)))

(declare-fun v_b!83 () Bool)

(assert (=> v_b!83 (= v_e!41 (+ 1 (v_size!0 (v_t!0 v_e!8))))))

(declare-fun v_d!33 () Bool)

(assert (=> v_d!33 (>= v_e!41 0)))

(assert (=> v_d!33 (= (v_size!0 v_e!8) v_e!41)))

(assert (= v_b!83 (and v_d!33 (not ((_ is v_Nil!0) v_e!8)))))

(assert (= v_b!82 (and v_d!33 ((_ is v_Nil!0) v_e!8))))

(assert (=> v_b!18 v_d!33))

(assert (=> v_b!18 v_d!20))

(assert (=> v_b!18 v_d!13))

(assert (=> v_d!6 v_d!1))

(assert (=> v_d!6 v_d!2))

(assert (=> v_d!6 v_d!4))

(assert (=> v_d!6 v_d!5))

(declare-fun v_b!84 () Bool)

(declare-fun v_e!42 () v_List!0)

(assert (=> v_b!84 (= v_e!42 v_tl!0)))

(declare-fun v_b!85 () Bool)

(assert (=> v_b!85 (= v_e!42 (v_Cons!0 (v_h!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))) (v___!0 (v_t!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))) v_tl!0)))))

(declare-fun v_d!34 () Bool)

(declare-fun v_e!43 () Bool)

(assert (=> v_d!34 v_e!43))

(declare-fun v_b!86 () Bool)

(assert (=> v_d!34 (=> (not v_b!86) (not v_e!43))))

(assert (=> v_d!34 (= (v___!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) v_tl!0) v_e!42)))

(declare-fun v_b!87 () Bool)

(assert (=> v_b!86 (=> (not v_b!87) (not v_e!43))))

(assert (=> v_b!87 (= v_e!43 (or (not (= v_tl!0 v_Nil!0)) (= v_e!42 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))))))))

(assert (= v_b!86 (and v_d!34 (= (v_content!0 v_e!42) ((_ map or) (v_content!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))) (v_content!0 v_tl!0))))))

(assert (= v_b!85 (and v_d!34 (not ((_ is v_Nil!0) (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))))))))

(assert (= v_b!84 (and v_d!34 ((_ is v_Nil!0) (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(assert (= v_b!87 (and v_b!86 (= (v_size!0 v_e!42) (+ (v_size!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1)))) (v_size!0 v_tl!0))))))

(assert (=> v_b!21 v_d!34))

(declare-fun v_b!88 () Bool)

(declare-fun v_e!44 () (Array v_A!0 Bool))

(assert (=> v_b!88 (= v_e!44 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!89 () Bool)

(assert (=> v_b!89 (= v_e!44 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!10) true) (v_content!0 (v_t!0 v_e!10))))))

(declare-fun v_d!35 () Bool)

(assert (=> v_d!35 (= (v_content!0 v_e!10) v_e!44)))

(assert (= v_b!89 (and v_d!35 (not ((_ is v_Nil!0) v_e!10)))))

(assert (= v_b!88 (and v_d!35 ((_ is v_Nil!0) v_e!10))))

(declare-fun v_m!12 () Bool)

(assert (=> v_b!89 v_m!12))

(declare-fun v_rd!22 () Bool)

(assert (=> v_b!89 v_rd!22))

(declare-fun v_rd!23 () Bool)

(assert (=> v_b!89 v_rd!23))

(assert (=> v_d!7 v_d!35))

(declare-fun v_b!90 () Bool)

(declare-fun v_e!45 () (Array v_A!0 Bool))

(assert (=> v_b!90 (= v_e!45 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!91 () Bool)

(assert (=> v_b!91 (= v_e!45 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) true) (v_content!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))))))))

(declare-fun v_d!36 () Bool)

(assert (=> v_d!36 (= (v_content!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) v_e!45)))

(assert (= v_b!91 (and v_d!36 (not ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(assert (= v_b!90 (and v_d!36 ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1))))))

(declare-fun v_m!13 () Bool)

(assert (=> v_b!91 v_m!13))

(declare-fun v_rd!24 () Bool)

(assert (=> v_b!91 v_rd!24))

(declare-fun v_rd!25 () Bool)

(assert (=> v_b!91 v_rd!25))

(assert (=> v_d!7 v_d!36))

(assert (=> v_d!7 v_d!10))

(declare-fun v_b!92 () Bool)

(declare-fun v_e!46 () Int)

(assert (=> v_b!92 (= v_e!46 0)))

(declare-fun v_b!93 () Bool)

(assert (=> v_b!93 (= v_e!46 (+ 1 (v_size!0 (v_t!0 v_e!10))))))

(declare-fun v_d!37 () Bool)

(assert (=> v_d!37 (>= v_e!46 0)))

(assert (=> v_d!37 (= (v_size!0 v_e!10) v_e!46)))

(assert (= v_b!93 (and v_d!37 (not ((_ is v_Nil!0) v_e!10)))))

(assert (= v_b!92 (and v_d!37 ((_ is v_Nil!0) v_e!10))))

(assert (=> v_b!22 v_d!37))

(declare-fun v_b!94 () Bool)

(declare-fun v_e!47 () Int)

(assert (=> v_b!94 (= v_e!47 0)))

(declare-fun v_b!95 () Bool)

(assert (=> v_b!95 (= v_e!47 (+ 1 (v_size!0 (v_t!0 (v_t!0 (v___!0 v_l!0 v_lt!1))))))))

(declare-fun v_d!38 () Bool)

(assert (=> v_d!38 (>= v_e!47 0)))

(assert (=> v_d!38 (= (v_size!0 (v_t!0 (v___!0 v_l!0 v_lt!1))) v_e!47)))

(assert (= v_b!95 (and v_d!38 (not ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1)))))))

(assert (= v_b!94 (and v_d!38 ((_ is v_Nil!0) (v_t!0 (v___!0 v_l!0 v_lt!1))))))

(assert (=> v_b!22 v_d!38))

(assert (=> v_b!22 v_d!13))

(declare-fun v_b!96 () Bool)

(declare-fun v_e!48 () (Array v_A!0 Bool))

(assert (=> v_b!96 (= v_e!48 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!97 () Bool)

(assert (=> v_b!97 (= v_e!48 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_e!0)) true) (v_content!0 (v_t!0 (v_t!0 v_e!0)))))))

(declare-fun v_d!39 () Bool)

(assert (=> v_d!39 (= (v_content!0 (v_t!0 v_e!0)) v_e!48)))

(assert (= v_b!97 (and v_d!39 (not ((_ is v_Nil!0) (v_t!0 v_e!0))))))

(assert (= v_b!96 (and v_d!39 ((_ is v_Nil!0) (v_t!0 v_e!0)))))

(declare-fun v_m!14 () Bool)

(assert (=> v_b!97 v_m!14))

(declare-fun v_rd!26 () Bool)

(assert (=> v_b!97 v_rd!26))

(declare-fun v_rd!27 () Bool)

(assert (=> v_b!97 v_rd!27))

(assert (=> v_b!25 v_d!39))

(assert (=> v_b!27 v_d!36))

(declare-fun v_b!98 () Bool)

(declare-fun v_e!49 () (Array v_A!0 Bool))

(assert (=> v_b!98 (= v_e!49 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!99 () Bool)

(assert (=> v_b!99 (= v_e!49 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_tl!0)) true) (v_content!0 (v_t!0 (v_t!0 v_tl!0)))))))

(declare-fun v_d!40 () Bool)

(assert (=> v_d!40 (= (v_content!0 (v_t!0 v_tl!0)) v_e!49)))

(assert (= v_b!99 (and v_d!40 (not ((_ is v_Nil!0) (v_t!0 v_tl!0))))))

(assert (= v_b!98 (and v_d!40 ((_ is v_Nil!0) (v_t!0 v_tl!0)))))

(declare-fun v_m!15 () Bool)

(assert (=> v_b!99 v_m!15))

(declare-fun v_rd!28 () Bool)

(assert (=> v_b!99 v_rd!28))

(declare-fun v_rd!29 () Bool)

(assert (=> v_b!99 v_rd!29))

(assert (=> v_b!29 v_d!40))

(declare-fun v_b!100 () Bool)

(declare-fun v_e!50 () Int)

(assert (=> v_b!100 (= v_e!50 0)))

(declare-fun v_b!101 () Bool)

(assert (=> v_b!101 (= v_e!50 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_e!0)))))))

(declare-fun v_d!41 () Bool)

(assert (=> v_d!41 (>= v_e!50 0)))

(assert (=> v_d!41 (= (v_size!0 (v_t!0 v_e!0)) v_e!50)))

(assert (= v_b!101 (and v_d!41 (not ((_ is v_Nil!0) (v_t!0 v_e!0))))))

(assert (= v_b!100 (and v_d!41 ((_ is v_Nil!0) (v_t!0 v_e!0)))))

(assert (=> v_b!31 v_d!41))

(assert (=> v_b!33 v_d!38))

(declare-fun v_b!102 () Bool)

(declare-fun v_e!51 () Int)

(assert (=> v_b!102 (= v_e!51 0)))

(declare-fun v_b!103 () Bool)

(assert (=> v_b!103 (= v_e!51 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_tl!0)))))))

(declare-fun v_d!42 () Bool)

(assert (=> v_d!42 (>= v_e!51 0)))

(assert (=> v_d!42 (= (v_size!0 (v_t!0 v_tl!0)) v_e!51)))

(assert (= v_b!103 (and v_d!42 (not ((_ is v_Nil!0) (v_t!0 v_tl!0))))))

(assert (= v_b!102 (and v_d!42 ((_ is v_Nil!0) (v_t!0 v_tl!0)))))

(assert (=> v_b!35 v_d!42))

(declare-fun v_b!104 () Bool)

(declare-fun v_e!52 () v_List!0)

(assert (=> v_b!104 (= v_e!52 v_lt!1)))

(declare-fun v_b!105 () Bool)

(assert (=> v_b!105 (= v_e!52 (v_Cons!0 (v_h!0 (v_t!0 (v_t!0 v_l!0))) (v___!0 (v_t!0 (v_t!0 (v_t!0 v_l!0))) v_lt!1)))))

(declare-fun v_d!43 () Bool)

(declare-fun v_e!53 () Bool)

(assert (=> v_d!43 v_e!53))

(declare-fun v_b!106 () Bool)

(assert (=> v_d!43 (=> (not v_b!106) (not v_e!53))))

(assert (=> v_d!43 (= (v___!0 (v_t!0 (v_t!0 v_l!0)) v_lt!1) v_e!52)))

(declare-fun v_b!107 () Bool)

(assert (=> v_b!106 (=> (not v_b!107) (not v_e!53))))

(assert (=> v_b!107 (= v_e!53 (or (not (= v_lt!1 v_Nil!0)) (= v_e!52 (v_t!0 (v_t!0 v_l!0)))))))

(assert (= v_b!106 (and v_d!43 (= (v_content!0 v_e!52) ((_ map or) (v_content!0 (v_t!0 (v_t!0 v_l!0))) (v_content!0 v_lt!1))))))

(assert (= v_b!105 (and v_d!43 (not ((_ is v_Nil!0) (v_t!0 (v_t!0 v_l!0)))))))

(assert (= v_b!104 (and v_d!43 ((_ is v_Nil!0) (v_t!0 (v_t!0 v_l!0))))))

(assert (= v_b!107 (and v_b!106 (= (v_size!0 v_e!52) (+ (v_size!0 (v_t!0 (v_t!0 v_l!0))) (v_size!0 v_lt!1))))))

(assert (=> v_b!37 v_d!43))

(declare-fun v_b!108 () Bool)

(declare-fun v_e!54 () (Array v_A!0 Bool))

(assert (=> v_b!108 (= v_e!54 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!109 () Bool)

(assert (=> v_b!109 (= v_e!54 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!18) true) (v_content!0 (v_t!0 v_e!18))))))

(declare-fun v_d!44 () Bool)

(assert (=> v_d!44 (= (v_content!0 v_e!18) v_e!54)))

(assert (= v_b!109 (and v_d!44 (not ((_ is v_Nil!0) v_e!18)))))

(assert (= v_b!108 (and v_d!44 ((_ is v_Nil!0) v_e!18))))

(declare-fun v_m!16 () Bool)

(assert (=> v_b!109 v_m!16))

(declare-fun v_rd!30 () Bool)

(assert (=> v_b!109 v_rd!30))

(declare-fun v_rd!31 () Bool)

(assert (=> v_b!109 v_rd!31))

(assert (=> v_d!14 v_d!44))

(declare-fun v_b!110 () Bool)

(declare-fun v_e!55 () (Array v_A!0 Bool))

(assert (=> v_b!110 (= v_e!55 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!111 () Bool)

(assert (=> v_b!111 (= v_e!55 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_l!0)) true) (v_content!0 (v_t!0 (v_t!0 v_l!0)))))))

(declare-fun v_d!45 () Bool)

(assert (=> v_d!45 (= (v_content!0 (v_t!0 v_l!0)) v_e!55)))

(assert (= v_b!111 (and v_d!45 (not ((_ is v_Nil!0) (v_t!0 v_l!0))))))

(assert (= v_b!110 (and v_d!45 ((_ is v_Nil!0) (v_t!0 v_l!0)))))

(declare-fun v_m!17 () Bool)

(assert (=> v_b!111 v_m!17))

(declare-fun v_rd!32 () Bool)

(assert (=> v_b!111 v_rd!32))

(declare-fun v_rd!33 () Bool)

(assert (=> v_b!111 v_rd!33))

(assert (=> v_d!14 v_d!45))

(assert (=> v_d!14 v_d!17))

(declare-fun v_b!112 () Bool)

(declare-fun v_e!56 () Int)

(assert (=> v_b!112 (= v_e!56 0)))

(declare-fun v_b!113 () Bool)

(assert (=> v_b!113 (= v_e!56 (+ 1 (v_size!0 (v_t!0 v_e!18))))))

(declare-fun v_d!46 () Bool)

(assert (=> v_d!46 (>= v_e!56 0)))

(assert (=> v_d!46 (= (v_size!0 v_e!18) v_e!56)))

(assert (= v_b!113 (and v_d!46 (not ((_ is v_Nil!0) v_e!18)))))

(assert (= v_b!112 (and v_d!46 ((_ is v_Nil!0) v_e!18))))

(assert (=> v_b!38 v_d!46))

(declare-fun v_b!114 () Bool)

(declare-fun v_e!57 () Int)

(assert (=> v_b!114 (= v_e!57 0)))

(declare-fun v_b!115 () Bool)

(assert (=> v_b!115 (= v_e!57 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_l!0)))))))

(declare-fun v_d!47 () Bool)

(assert (=> v_d!47 (>= v_e!57 0)))

(assert (=> v_d!47 (= (v_size!0 (v_t!0 v_l!0)) v_e!57)))

(assert (= v_b!115 (and v_d!47 (not ((_ is v_Nil!0) (v_t!0 v_l!0))))))

(assert (= v_b!114 (and v_d!47 ((_ is v_Nil!0) (v_t!0 v_l!0)))))

(assert (=> v_b!38 v_d!47))

(assert (=> v_b!38 v_d!20))

(declare-fun v_b!116 () Bool)

(declare-fun v_e!58 () (Array v_A!0 Bool))

(assert (=> v_b!116 (= v_e!58 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!117 () Bool)

(assert (=> v_b!117 (= v_e!58 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_e!2)) true) (v_content!0 (v_t!0 (v_t!0 v_e!2)))))))

(declare-fun v_d!48 () Bool)

(assert (=> v_d!48 (= (v_content!0 (v_t!0 v_e!2)) v_e!58)))

(assert (= v_b!117 (and v_d!48 (not ((_ is v_Nil!0) (v_t!0 v_e!2))))))

(assert (= v_b!116 (and v_d!48 ((_ is v_Nil!0) (v_t!0 v_e!2)))))

(declare-fun v_m!18 () Bool)

(assert (=> v_b!117 v_m!18))

(declare-fun v_rd!34 () Bool)

(assert (=> v_b!117 v_rd!34))

(declare-fun v_rd!35 () Bool)

(assert (=> v_b!117 v_rd!35))

(assert (=> v_b!41 v_d!48))

(assert (=> v_b!43 v_d!45))

(declare-fun v_b!118 () Bool)

(declare-fun v_e!59 () (Array v_A!0 Bool))

(assert (=> v_b!118 (= v_e!59 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!119 () Bool)

(assert (=> v_b!119 (= v_e!59 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_lt!1)) true) (v_content!0 (v_t!0 (v_t!0 v_lt!1)))))))

(declare-fun v_d!49 () Bool)

(assert (=> v_d!49 (= (v_content!0 (v_t!0 v_lt!1)) v_e!59)))

(assert (= v_b!119 (and v_d!49 (not ((_ is v_Nil!0) (v_t!0 v_lt!1))))))

(assert (= v_b!118 (and v_d!49 ((_ is v_Nil!0) (v_t!0 v_lt!1)))))

(declare-fun v_m!19 () Bool)

(assert (=> v_b!119 v_m!19))

(declare-fun v_rd!36 () Bool)

(assert (=> v_b!119 v_rd!36))

(declare-fun v_rd!37 () Bool)

(assert (=> v_b!119 v_rd!37))

(assert (=> v_b!45 v_d!49))

(declare-fun v_b!120 () Bool)

(declare-fun v_e!60 () Int)

(assert (=> v_b!120 (= v_e!60 0)))

(declare-fun v_b!121 () Bool)

(assert (=> v_b!121 (= v_e!60 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_e!2)))))))

(declare-fun v_d!50 () Bool)

(assert (=> v_d!50 (>= v_e!60 0)))

(assert (=> v_d!50 (= (v_size!0 (v_t!0 v_e!2)) v_e!60)))

(assert (= v_b!121 (and v_d!50 (not ((_ is v_Nil!0) (v_t!0 v_e!2))))))

(assert (= v_b!120 (and v_d!50 ((_ is v_Nil!0) (v_t!0 v_e!2)))))

(assert (=> v_b!47 v_d!50))

(assert (=> v_b!49 v_d!47))

(declare-fun v_b!122 () Bool)

(declare-fun v_e!61 () Int)

(assert (=> v_b!122 (= v_e!61 0)))

(declare-fun v_b!123 () Bool)

(assert (=> v_b!123 (= v_e!61 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_lt!1)))))))

(declare-fun v_d!51 () Bool)

(assert (=> v_d!51 (>= v_e!61 0)))

(assert (=> v_d!51 (= (v_size!0 (v_t!0 v_lt!1)) v_e!61)))

(assert (= v_b!123 (and v_d!51 (not ((_ is v_Nil!0) (v_t!0 v_lt!1))))))

(assert (= v_b!122 (and v_d!51 ((_ is v_Nil!0) (v_t!0 v_lt!1)))))

(assert (=> v_b!51 v_d!51))

(declare-fun v_b!124 () Bool)

(declare-fun v_e!62 () v_List!0)

(assert (=> v_b!124 (= v_e!62 (v_Cons!0 v_x!0 v_tl!0))))

(declare-fun v_b!125 () Bool)

(assert (=> v_b!125 (= v_e!62 (v_Cons!0 (v_h!0 (v_t!0 (v_t!0 v_l!0))) (v___!0 (v_t!0 (v_t!0 (v_t!0 v_l!0))) (v_Cons!0 v_x!0 v_tl!0))))))

(declare-fun v_d!52 () Bool)

(declare-fun v_e!63 () Bool)

(assert (=> v_d!52 v_e!63))

(declare-fun v_b!126 () Bool)

(assert (=> v_d!52 (=> (not v_b!126) (not v_e!63))))

(assert (=> v_d!52 (= (v___!0 (v_t!0 (v_t!0 v_l!0)) (v_Cons!0 v_x!0 v_tl!0)) v_e!62)))

(declare-fun v_b!127 () Bool)

(assert (=> v_b!126 (=> (not v_b!127) (not v_e!63))))

(assert (=> v_b!127 (= v_e!63 (or (not (= (v_Cons!0 v_x!0 v_tl!0) v_Nil!0)) (= v_e!62 (v_t!0 (v_t!0 v_l!0)))))))

(assert (= v_b!126 (and v_d!52 (= (v_content!0 v_e!62) ((_ map or) (v_content!0 (v_t!0 (v_t!0 v_l!0))) (v_content!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (= v_b!125 (and v_d!52 (not ((_ is v_Nil!0) (v_t!0 (v_t!0 v_l!0)))))))

(assert (= v_b!124 (and v_d!52 ((_ is v_Nil!0) (v_t!0 (v_t!0 v_l!0))))))

(assert (= v_b!127 (and v_b!126 (= (v_size!0 v_e!62) (+ (v_size!0 (v_t!0 (v_t!0 v_l!0))) (v_size!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (=> v_b!53 v_d!52))

(declare-fun v_b!128 () Bool)

(declare-fun v_e!64 () (Array v_A!0 Bool))

(assert (=> v_b!128 (= v_e!64 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!129 () Bool)

(assert (=> v_b!129 (= v_e!64 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 v_e!26) true) (v_content!0 (v_t!0 v_e!26))))))

(declare-fun v_d!53 () Bool)

(assert (=> v_d!53 (= (v_content!0 v_e!26) v_e!64)))

(assert (= v_b!129 (and v_d!53 (not ((_ is v_Nil!0) v_e!26)))))

(assert (= v_b!128 (and v_d!53 ((_ is v_Nil!0) v_e!26))))

(declare-fun v_m!20 () Bool)

(assert (=> v_b!129 v_m!20))

(declare-fun v_rd!38 () Bool)

(assert (=> v_b!129 v_rd!38))

(declare-fun v_rd!39 () Bool)

(assert (=> v_b!129 v_rd!39))

(assert (=> v_d!21 v_d!53))

(assert (=> v_d!21 v_d!45))

(assert (=> v_d!21 v_d!23))

(declare-fun v_b!130 () Bool)

(declare-fun v_e!65 () Int)

(assert (=> v_b!130 (= v_e!65 0)))

(declare-fun v_b!131 () Bool)

(assert (=> v_b!131 (= v_e!65 (+ 1 (v_size!0 (v_t!0 v_e!26))))))

(declare-fun v_d!54 () Bool)

(assert (=> v_d!54 (>= v_e!65 0)))

(assert (=> v_d!54 (= (v_size!0 v_e!26) v_e!65)))

(assert (= v_b!131 (and v_d!54 (not ((_ is v_Nil!0) v_e!26)))))

(assert (= v_b!130 (and v_d!54 ((_ is v_Nil!0) v_e!26))))

(assert (=> v_b!54 v_d!54))

(assert (=> v_b!54 v_d!47))

(assert (=> v_b!54 v_d!25))

(declare-fun v_b!132 () Bool)

(declare-fun v_e!66 () (Array v_A!0 Bool))

(assert (=> v_b!132 (= v_e!66 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!133 () Bool)

(assert (=> v_b!133 (= v_e!66 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 v_e!4)) true) (v_content!0 (v_t!0 (v_t!0 v_e!4)))))))

(declare-fun v_d!55 () Bool)

(assert (=> v_d!55 (= (v_content!0 (v_t!0 v_e!4)) v_e!66)))

(assert (= v_b!133 (and v_d!55 (not ((_ is v_Nil!0) (v_t!0 v_e!4))))))

(assert (= v_b!132 (and v_d!55 ((_ is v_Nil!0) (v_t!0 v_e!4)))))

(declare-fun v_m!21 () Bool)

(assert (=> v_b!133 v_m!21))

(declare-fun v_rd!40 () Bool)

(assert (=> v_b!133 v_rd!40))

(declare-fun v_rd!41 () Bool)

(assert (=> v_b!133 v_rd!41))

(assert (=> v_b!57 v_d!55))

(declare-fun v_b!134 () Bool)

(declare-fun v_e!67 () (Array v_A!0 Bool))

(assert (=> v_b!134 (= v_e!67 ((as const (Array v_A!0 Bool)) false))))

(declare-fun v_b!135 () Bool)

(assert (=> v_b!135 (= v_e!67 ((_ map or) (store ((as const (Array v_A!0 Bool)) false) (v_h!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0))) true) (v_content!0 (v_t!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0))))))))

(declare-fun v_d!56 () Bool)

(assert (=> v_d!56 (= (v_content!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0))) v_e!67)))

(assert (= v_b!135 (and v_d!56 (not ((_ is v_Nil!0) (v_t!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (= v_b!134 (and v_d!56 ((_ is v_Nil!0) (v_t!0 (v_Cons!0 v_x!0 v_tl!0))))))

(declare-fun v_m!22 () Bool)

(assert (=> v_b!135 v_m!22))

(declare-fun v_rd!42 () Bool)

(assert (=> v_b!135 v_rd!42))

(declare-fun v_rd!43 () Bool)

(assert (=> v_b!135 v_rd!43))

(assert (=> v_b!59 v_d!56))

(declare-fun v_b!136 () Bool)

(declare-fun v_e!68 () Int)

(assert (=> v_b!136 (= v_e!68 0)))

(declare-fun v_b!137 () Bool)

(assert (=> v_b!137 (= v_e!68 (+ 1 (v_size!0 (v_t!0 (v_t!0 v_e!4)))))))

(declare-fun v_d!57 () Bool)

(assert (=> v_d!57 (>= v_e!68 0)))

(assert (=> v_d!57 (= (v_size!0 (v_t!0 v_e!4)) v_e!68)))

(assert (= v_b!137 (and v_d!57 (not ((_ is v_Nil!0) (v_t!0 v_e!4))))))

(assert (= v_b!136 (and v_d!57 ((_ is v_Nil!0) (v_t!0 v_e!4)))))

(assert (=> v_b!61 v_d!57))

(declare-fun v_b!138 () Bool)

(declare-fun v_e!69 () Int)

(assert (=> v_b!138 (= v_e!69 0)))

(declare-fun v_b!139 () Bool)

(assert (=> v_b!139 (= v_e!69 (+ 1 (v_size!0 (v_t!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0))))))))

(declare-fun v_d!58 () Bool)

(assert (=> v_d!58 (>= v_e!69 0)))

(assert (=> v_d!58 (= (v_size!0 (v_t!0 (v_Cons!0 v_x!0 v_tl!0))) v_e!69)))

(assert (= v_b!139 (and v_d!58 (not ((_ is v_Nil!0) (v_t!0 (v_Cons!0 v_x!0 v_tl!0)))))))

(assert (= v_b!138 (and v_d!58 ((_ is v_Nil!0) (v_t!0 (v_Cons!0 v_x!0 v_tl!0))))))

(assert (=> v_b!63 v_d!58))

(set-info :status unsat)
(check-sat-assuming ((not v_b!65) (not v_d!26) (not v_b!66) (not v_b!69) (not v_b!71) (not v_b!73) (not v_b!75) (not v_b!77) (not v_d!31) (not v_b!78) (not v_b!81) (not v_b!83) (not v_b!85) (not v_d!34) (not v_b!86) (not v_b!89) (not v_b!91) (not v_b!93) (not v_b!95) (not v_b!97) (not v_b!99) (not v_b!101) (not v_b!103) (not v_b!105) (not v_d!43) (not v_b!106) (not v_b!109) (not v_b!111) (not v_b!113) (not v_b!115) (not v_b!117) (not v_b!119) (not v_b!121) (not v_b!123) (not v_b!125) (not v_d!52) (not v_b!126) (not v_b!129) (not v_b!131) (not v_b!133) (not v_b!135) (not v_b!137) (not v_b!139) (not v_b_lambda!1) v_b_and!1 (not v_b_next!0)))

(set-info :status unsat)
(check-sat-assuming (v_b_and!1 (not v_b_next!0)))
