(global["webpackJsonp"] = global["webpackJsonp"] || []).push([
  ["pages/contact_feedback/edit"], {
    "2fb6": function (e, t, r) {
      "use strict";
      var n, o = {
          uniDataSelect: function () {
            return Promise.all([r.e("common/vendor"), r.e("components/uni-data-select/uni-data-select")]).then(r.bind(null, "b904"))
          },
          uniDatetimePicker: function () {
            return Promise.all([r.e("common/vendor"), r.e("components/uni-datetime-picker/uni-datetime-picker")]).then(r.bind(null, "35cd"))
          },
          uniIcons: function () {
            return Promise.all([r.e("common/vendor"), r.e("components/uni-icons/uni-icons")]).then(r.bind(null, "2ba4"))
          }
        },
        i = function () {
          var e = this,
            t = e.$createElement,
            r = (e._self._c, e.$check_field("set", "registered_users") || e.$check_field("add", "registered_users") || e.$check_field("get", "registered_users")),
            n = r ? e.form["registered_users"] && e.$check_field("set", "registered_users") || !e.form["registered_users"] && e.$check_field("add", "registered_users") : null,
            o = r && !n ? e.$check_field("get", "registered_users") : null,
            i = e.$check_field("set", "user_name") || e.$check_field("add", "user_name") || e.$check_field("get", "user_name"),
            a = i ? e.form["user_name"] && e.$check_field("set", "user_name") || !e.form["user_name"] && e.$check_field("add", "user_name") : null,
            c = i && !a ? e.$check_field("get", "user_name") : null,
            s = e.$check_field("set", "mobile_phone_number") || e.$check_field("add", "mobile_phone_number") || e.$check_field("get", "mobile_phone_number"),
            l = s ? e.form["mobile_phone_number"] && e.$check_field("set", "mobile_phone_number") || !e.form["mobile_phone_number"] && e.$check_field("add", "mobile_phone_number") : null,
            u = s && !l ? e.$check_field("get", "mobile_phone_number") : null,
            f = e.$check_field("set", "feedback_time") || e.$check_field("add", "feedback_time") || e.$check_field("get", "feedback_time"),
            d = f ? e.form["feedback_time"] && e.$check_field("set", "feedback_time") || !e.form["feedback_time"] && e.$check_field("add", "feedback_time") : null,
            _ = f && !d ? e.$check_field("get", "feedback_time") : null,
            h = e.$check_field("set", "feedback_type") || e.$check_field("add", "feedback_type") || e.$check_field("get", "feedback_type"),
            m = h ? e.form["feedback_type"] && e.$check_field("set", "feedback_type") || !e.form["feedback_type"] && e.$check_field("add", "feedback_type") : null,
            p = h && !m ? e.$check_field("get", "feedback_type") : null,
            b = e.$check_field("set", "upload_images") || e.$check_field("add", "upload_images") || e.$check_field("get", "upload_images"),
            g = b ? e.form["upload_images"] && e.$check_field("set", "upload_images") : null,
            y = b && g && e.disabledObj["upload_images_isDisabled"] ? e.$fullUrl(e.form["upload_images"]) : null,
            k = b && g && !e.disabledObj["upload_images_isDisabled"] ? e.$fullUrl(e.form["upload_images"]) : null,
            v = b && !g ? !e.form["upload_images"] && e.$check_field("add", "upload_images") : null,
            $ = !b || g || v ? null : e.$check_field("get", "upload_images"),
            w = b && !g && !v && $ ? e.$fullUrl(e.form["upload_images"]) : null,
            x = e.$check_field("set", "feedback_content") || e.$check_field("add", "feedback_content") || e.$check_field("get", "feedback_content"),
            j = x ? e.form["feedback_content"] && e.$check_field("set", "feedback_content") || !e.form["feedback_content"] && e.$check_field("add", "feedback_content") : null,
            L = x && !j ? e.$check_field("get", "feedback_content") : null,
            E = e.$check_field("set", "reply_content") || e.$check_field("add", "reply_content") || e.$check_field("get", "reply_content"),
            O = E ? e.form["reply_content"] && e.$check_field("set", "reply_content") || !e.form["reply_content"] && e.$check_field("add", "reply_content") : null,
            P = E && !O ? e.$check_field("get", "reply_content") : null;
          e.$mp.data = Object.assign({}, {
            $root: {
              m0: r,
              m1: n,
              m2: o,
              m3: i,
              m4: a,
              m5: c,
              m6: s,
              m7: l,
              m8: u,
              m9: f,
              m10: d,
              m11: _,
              m12: h,
              m13: m,
              m14: p,
              m15: b,
              m16: g,
              m17: y,
              m18: k,
              m19: v,
              m20: $,
              m21: w,
              m22: x,
              m23: j,
              m24: L,
              m25: E,
              m26: O,
              m27: P
            }
          })
        },
        a = [],
        c = r("4a5d"),
        s = c["a"],
        l = (r("cde0"), r("3b6f"), r("f0c5")),
        u = Object(l["a"])(s, i, a, !1, null, "88c51c56", null, !1, o, n);
      t["a"] = u.exports
    },
    "3b6f": function (e, t, r) {
      "use strict";
      var n = r("b2d3"),
        o = r.n(n);
      o.a
    },
    "4a5d": function (e, t, r) {
      "use strict";
      (function (e) {
        var n = r("dc88");

        function o(e) {
          return o = "function" == typeof Symbol && "symbol" == typeof Symbol.iterator ? function (e) {
            return typeof e
          } : function (e) {
            return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : typeof e
          }, o(e)
        }

        function i() {
          /*! regenerator-runtime -- Copyright (c) 2014-present, Facebook, Inc. -- license (MIT): https://github.com/facebook/regenerator/blob/main/LICENSE */
          i = function () {
            return e
          };
          var e = {},
            t = Object.prototype,
            r = t.hasOwnProperty,
            n = "function" == typeof Symbol ? Symbol : {},
            a = n.iterator || "@@iterator",
            c = n.asyncIterator || "@@asyncIterator",
            s = n.toStringTag || "@@toStringTag";

          function l(e, t, r) {
            return Object.defineProperty(e, t, {
              value: r,
              enumerable: !0,
              configurable: !0,
              writable: !0
            }), e[t]
          }
          try {
            l({}, "")
          } catch (O) {
            l = function (e, t, r) {
              return e[t] = r
            }
          }

          function u(e, t, r, n) {
            var o = t && t.prototype instanceof _ ? t : _,
              i = Object.create(o.prototype),
              a = new j(n || []);
            return i._invoke = function (e, t, r) {
              var n = "suspendedStart";
              return function (o, i) {
                if ("executing" === n) throw new Error("Generator is already running");
                if ("completed" === n) {
                  if ("throw" === o) throw i;
                  return E()
                }
                for (r.method = o, r.arg = i;;) {
                  var a = r.delegate;
                  if (a) {
                    var c = $(a, r);
                    if (c) {
                      if (c === d) continue;
                      return c
                    }
                  }
                  if ("next" === r.method) r.sent = r._sent = r.arg;
                  else if ("throw" === r.method) {
                    if ("suspendedStart" === n) throw n = "completed", r.arg;
                    r.dispatchException(r.arg)
                  } else "return" === r.method && r.abrupt("return", r.arg);
                  n = "executing";
                  var s = f(e, t, r);
                  if ("normal" === s.type) {
                    if (n = r.done ? "completed" : "suspendedYield", s.arg === d) continue;
                    return {
                      value: s.arg,
                      done: r.done
                    }
                  }
                  "throw" === s.type && (n = "completed", r.method = "throw", r.arg = s.arg)
                }
              }
            }(e, r, a), i
          }

          function f(e, t, r) {
            try {
              return {
                type: "normal",
                arg: e.call(t, r)
              }
            } catch (O) {
              return {
                type: "throw",
                arg: O
              }
            }
          }
          e.wrap = u;
          var d = {};

          function _() {}

          function h() {}

          function m() {}
          var p = {};
          l(p, a, (function () {
            return this
          }));
          var b = Object.getPrototypeOf,
            g = b && b(b(L([])));
          g && g !== t && r.call(g, a) && (p = g);
          var y = m.prototype = _.prototype = Object.create(p);

          function k(e) {
            ["next", "throw", "return"].forEach((function (t) {
              l(e, t, (function (e) {
                return this._invoke(t, e)
              }))
            }))
          }

          function v(e, t) {
            function n(i, a, c, s) {
              var l = f(e[i], e, a);
              if ("throw" !== l.type) {
                var u = l.arg,
                  d = u.value;
                return d && "object" == o(d) && r.call(d, "__await") ? t.resolve(d.__await).then((function (e) {
                  n("next", e, c, s)
                }), (function (e) {
                  n("throw", e, c, s)
                })) : t.resolve(d).then((function (e) {
                  u.value = e, c(u)
                }), (function (e) {
                  return n("throw", e, c, s)
                }))
              }
              s(l.arg)
            }
            var i;
            this._invoke = function (e, r) {
              function o() {
                return new t((function (t, o) {
                  n(e, r, t, o)
                }))
              }
              return i = i ? i.then(o, o) : o()
            }
          }

          function $(e, t) {
            var r = e.iterator[t.method];
            if (void 0 === r) {
              if (t.delegate = null, "throw" === t.method) {
                if (e.iterator.return && (t.method = "return", t.arg = void 0, $(e, t), "throw" === t.method)) return d;
                t.method = "throw", t.arg = new TypeError("The iterator does not provide a 'throw' method")
              }
              return d
            }
            var n = f(r, e.iterator, t.arg);
            if ("throw" === n.type) return t.method = "throw", t.arg = n.arg, t.delegate = null, d;
            var o = n.arg;
            return o ? o.done ? (t[e.resultName] = o.value, t.next = e.nextLoc, "return" !== t.method && (t.method = "next", t.arg = void 0), t.delegate = null, d) : o : (t.method = "throw", t.arg = new TypeError("iterator result is not an object"), t.delegate = null, d)
          }

          function w(e) {
            var t = {
              tryLoc: e[0]
            };
            1 in e && (t.catchLoc = e[1]), 2 in e && (t.finallyLoc = e[2], t.afterLoc = e[3]), this.tryEntries.push(t)
          }

          function x(e) {
            var t = e.completion || {};
            t.type = "normal", delete t.arg, e.completion = t
          }

          function j(e) {
            this.tryEntries = [{
              tryLoc: "root"
            }], e.forEach(w, this), this.reset(!0)
          }

          function L(e) {
            if (e) {
              var t = e[a];
              if (t) return t.call(e);
              if ("function" == typeof e.next) return e;
              if (!isNaN(e.length)) {
                var n = -1,
                  o = function t() {
                    for (; ++n < e.length;)
                      if (r.call(e, n)) return t.value = e[n], t.done = !1, t;
                    return t.value = void 0, t.done = !0, t
                  };
                return o.next = o
              }
            }
            return {
              next: E
            }
          }

          function E() {
            return {
              value: void 0,
              done: !0
            }
          }
          return h.prototype = m, l(y, "constructor", m), l(m, "constructor", h), h.displayName = l(m, s, "GeneratorFunction"), e.isGeneratorFunction = function (e) {
            var t = "function" == typeof e && e.constructor;
            return !!t && (t === h || "GeneratorFunction" === (t.displayName || t.name))
          }, e.mark = function (e) {
            return Object.setPrototypeOf ? Object.setPrototypeOf(e, m) : (e.__proto__ = m, l(e, s, "GeneratorFunction")), e.prototype = Object.create(y), e
          }, e.awrap = function (e) {
            return {
              __await: e
            }
          }, k(v.prototype), l(v.prototype, c, (function () {
            return this
          })), e.AsyncIterator = v, e.async = function (t, r, n, o, i) {
            void 0 === i && (i = Promise);
            var a = new v(u(t, r, n, o), i);
            return e.isGeneratorFunction(r) ? a : a.next().then((function (e) {
              return e.done ? e.value : a.next()
            }))
          }, k(y), l(y, s, "Generator"), l(y, a, (function () {
            return this
          })), l(y, "toString", (function () {
            return "[object Generator]"
          })), e.keys = function (e) {
            var t = [];
            for (var r in e) t.push(r);
            return t.reverse(),
              function r() {
                for (; t.length;) {
                  var n = t.pop();
                  if (n in e) return r.value = n, r.done = !1, r
                }
                return r.done = !0, r
              }
          }, e.values = L, j.prototype = {
            constructor: j,
            reset: function (e) {
              if (this.prev = 0, this.next = 0, this.sent = this._sent = void 0, this.done = !1, this.delegate = null, this.method = "next", this.arg = void 0, this.tryEntries.forEach(x), !e)
                for (var t in this) "t" === t.charAt(0) && r.call(this, t) && !isNaN(+t.slice(1)) && (this[t] = void 0)
            },
            stop: function () {
              this.done = !0;
              var e = this.tryEntries[0].completion;
              if ("throw" === e.type) throw e.arg;
              return this.rval
            },
            dispatchException: function (e) {
              if (this.done) throw e;
              var t = this;

              function n(r, n) {
                return a.type = "throw", a.arg = e, t.next = r, n && (t.method = "next", t.arg = void 0), !!n
              }
              for (var o = this.tryEntries.length - 1; o >= 0; --o) {
                var i = this.tryEntries[o],
                  a = i.completion;
                if ("root" === i.tryLoc) return n("end");
                if (i.tryLoc <= this.prev) {
                  var c = r.call(i, "catchLoc"),
                    s = r.call(i, "finallyLoc");
                  if (c && s) {
                    if (this.prev < i.catchLoc) return n(i.catchLoc, !0);
                    if (this.prev < i.finallyLoc) return n(i.finallyLoc)
                  } else if (c) {
                    if (this.prev < i.catchLoc) return n(i.catchLoc, !0)
                  } else {
                    if (!s) throw new Error("try statement without catch or finally");
                    if (this.prev < i.finallyLoc) return n(i.finallyLoc)
                  }
                }
              }
            },
            abrupt: function (e, t) {
              for (var n = this.tryEntries.length - 1; n >= 0; --n) {
                var o = this.tryEntries[n];
                if (o.tryLoc <= this.prev && r.call(o, "finallyLoc") && this.prev < o.finallyLoc) {
                  var i = o;
                  break
                }
              }
              i && ("break" === e || "continue" === e) && i.tryLoc <= t && t <= i.finallyLoc && (i = null);
              var a = i ? i.completion : {};
              return a.type = e, a.arg = t, i ? (this.method = "next", this.next = i.finallyLoc, d) : this.complete(a)
            },
            complete: function (e, t) {
              if ("throw" === e.type) throw e.arg;
              return "break" === e.type || "continue" === e.type ? this.next = e.arg : "return" === e.type ? (this.rval = this.arg = e.arg, this.method = "return", this.next = "end") : "normal" === e.type && t && (this.next = t), d
            },
            finish: function (e) {
              for (var t = this.tryEntries.length - 1; t >= 0; --t) {
                var r = this.tryEntries[t];
                if (r.finallyLoc === e) return this.complete(r.completion, r.afterLoc), x(r), d
              }
            },
            catch: function (e) {
              for (var t = this.tryEntries.length - 1; t >= 0; --t) {
                var r = this.tryEntries[t];
                if (r.tryLoc === e) {
                  var n = r.completion;
                  if ("throw" === n.type) {
                    var o = n.arg;
                    x(r)
                  }
                  return o
                }
              }
              throw new Error("illegal catch attempt")
            },
            delegateYield: function (e, t, r) {
              return this.delegate = {
                iterator: L(e),
                resultName: t,
                nextLoc: r
              }, "next" === this.method && (this.arg = void 0), d
            }
          }, e
        }

        function a(e, t, r, n, o, i, a) {
          try {
            var c = e[i](a),
              s = c.value
          } catch (l) {
            return void r(l)
          }
          c.done ? t(s) : Promise.resolve(s).then(n, o)
        }

        function c(e) {
          return function () {
            var t = this,
              r = arguments;
            return new Promise((function (n, o) {
              var i = e.apply(t, r);

              function c(e) {
                a(i, n, o, c, s, "next", e)
              }

              function s(e) {
                a(i, n, o, c, s, "throw", e)
              }
              c(void 0)
            }))
          }
        }
        t["a"] = {
          mixins: [n["a"]],
          data: function () {
            return {
              url_get_obj: "~/api/contact_feedback/get_obj?",
              url_add: "~/api/contact_feedback/add?",
              url_set: "~/api/contact_feedback/set?",
              oauth: {
                signIn: !0,
                user_group: []
              },
              query: {
                registered_users: 0,
                user_name: "",
                mobile_phone_number: "",
                feedback_time: "",
                feedback_type: "",
                upload_images: "",
                feedback_content: "",
                reply_content: "",
                contact_feedback_id: 0
              },
              obj: {
                registered_users: 0,
                user_name: "",
                mobile_phone_number: "",
                feedback_time: this.$toTime((new Date).getTime(), "yyyy-MM-dd hh:mm:ss"),
                feedback_type: "",
                upload_images: "",
                feedback_content: "",
                reply_content: "",
                contact_feedback_id: 0
              },
              form: {
                registered_users: 0,
                user_name: "",
                mobile_phone_number: "",
                feedback_time: this.$toTime((new Date).getTime(), "yyyy-MM-dd hh:mm:ss"),
                feedback_type: "",
                upload_images: "",
                feedback_content: "",
                reply_content: "",
                contact_feedback_id: 0
              },
              disabledObj: {
                registered_users_isDisabled: !1,
                user_name_isDisabled: !1,
                mobile_phone_number_isDisabled: !1,
                feedback_time_isDisabled: !1,
                feedback_type_isDisabled: !1,
                upload_images_isDisabled: !1,
                feedback_content_isDisabled: !1,
                reply_content_isDisabled: !1
              },
              list_user_registered_users: [],
              list_feedback_type: [],
              field: "contact_feedback_id",
              table_key: "contact_feedback"
            }
          },
          methods: {
            submit_check: function (e) {
              return e.feedback_time ? null : "反馈时间不能为空"
            },
            get_list_user_registered_users: function () {
              var e = this;
              return c(i().mark((function t() {
                var r;
                return i().wrap((function (t) {
                  while (1) switch (t.prev = t.next) {
                    case 0:
                      return t.next = 2, e.$get("~/api/user/get_list?user_group=注册用户");
                    case 2:
                      r = t.sent, r.result && r.result.list ? r.result.list.map((function (t) {
                        return e.list_user_registered_users.push({
                          value: t.user_id,
                          text: t.nickname + "-" + t.username
                        })
                      })) : r.error && console.error(r.error);
                    case 4:
                    case "end":
                      return t.stop()
                  }
                }), t)
              })))()
            },
            get_user_session_registered_users: function () {
              var e = this;
              return c(i().mark((function t() {
                var r, n, o, a, c;
                return i().wrap((function (t) {
                  while (1) switch (t.prev = t.next) {
                    case 0:
                      return r = e, t.next = 3, e.$get("~/api/user_group/get_obj?name=注册用户");
                    case 3:
                      n = t.sent, n.result && n.result.obj ? (o = n.result.obj.source_table, a = r.$store.state.user.user_id, a && (c = "~/api/" + o + "/get_obj?", e.$get(c, {
                        user_id: r.$store.state.user.user_id
                      }, (function (e) {
                        if (e.result && e.result.obj) {
                          var t = [];
                          for (var n in e.result.obj) t.push(n);
                          var o = [];
                          for (var i in r.form) o.push(i);
                          r.form["registered_users"] = a, r.disabledObj["registered_users_isDisabled"] = !0;
                          for (var c = 0; c < t.length; c++)
                            if ("examine_state" !== t[c] && "examine_reply" !== t[c])
                              for (var s = 0; s < o.length; s++)
                                if (t[c] === o[s] && "registered_users" !== t[c]) {
                                  r.form[o[s]] = e.result.obj[t[c]], r.disabledObj[o[s] + "_isDisabled"] = !0;
                                  break
                                }
                        }
                      })))) : n.error && console.error(n.error);
                    case 5:
                    case "end":
                      return t.stop()
                  }
                }), t)
              })))()
            },
            get_list_feedback_type: function () {
              var e = this;
              return c(i().mark((function t() {
                return i().wrap((function (t) {
                  while (1) switch (t.prev = t.next) {
                    case 0:
                      ["宠物挂失", "流浪动物", "其他"].map((function (t) {
                        return e.list_feedback_type.push({
                          value: t,
                          text: t
                        })
                      }));
                    case 1:
                    case "end":
                      return t.stop()
                  }
                }), t)
              })))()
            },
            change_file: function (t) {
              var r = this;
              this.$chooseFile().then((function (n) {
                console.log(n);
                var o = e.uploadFile({
                  url: r.$fullUrl("/api/feedback/upload?"),
                  filePath: n[0].path,
                  name: "file",
                  formData: {
                    i_want_to_customize: "test"
                  },
                  header: {
                    "x-auth-token": r.$store.state.user.token
                  },
                  success: function (e) {
                    console.log(e);
                    var n = JSON.parse(e.data).result.url;
                    r.form[t] = n
                  }
                });
                o.onProgressUpdate((function (e) {
                  r.percent = e.progress, console.log("上传进度" + e.progress), console.log("已经上传的数据长度" + e.totalBytesSent), console.log("预期需要上传的数据总长度" + e.totalBytesExpectedToSend)
                }))
              }))
            },
            change_img: function (t) {
              var r = this;
              r.upload_img_flag = !1, e.chooseImage({
                count: 1,
                sizeType: ["original", "compressed"],
                sourceType: ["album"],
                success: function (n) {
                  var o = n.tempFilePaths,
                    i = e.uploadFile({
                      url: r.$fullUrl("/api/contact_feedback/upload?"),
                      filePath: o[0],
                      name: "file",
                      formData: {
                        contact_feedback: "test"
                      },
                      header: {
                        "x-auth-token": r.$store.state.user.token
                      },
                      success: function (e) {
                        var n = JSON.parse(e.data).result.url,
                          o = n;
                        r.form[t] = o
                      }
                    });
                  i.onProgressUpdate((function (e) {
                    r.percent = e.progress, console.log("上传进度" + e.progress), console.log("已经上传的数据长度" + e.totalBytesSent), console.log("预期需要上传的数据总长度" + e.totalBytesExpectedToSend)
                  }))
                },
                error: function (e) {
                  console.log(e)
                }
              })
            },
            get_obj_before: function (t) {
              var r = e.db.get("form");
              r && (delete r.examine_state, delete r.examine_reply, this.obj = e.push(this.obj, r), this.form = e.push(this.form, r));
              var n = [];
              for (var o in r) n.push(o);
              for (var i = 0; i < n.length; i++) this.disabledObj[n[i] + "_isDisabled"] = !0;
              return this.form["feedback_time"] && -1 === JSON.stringify(this.form["feedback_time"]).indexOf("-") && (this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]), "yyyy-MM-dd hh:mm:ss")), e.db.del("form"), t
            },
            get_obj_after: function (t, r) {
              var n = e.db.get("form"),
                o = Object.assign({}, n, this.obj);
              n && (this.obj = e.push(this.obj, o)), n && (this.form = e.push(this.form, n)), r && r(t)
            }
          },
          onLoad: function () {
            this.get_user_session_registered_users(), this.get_list_user_registered_users(), this.get_list_feedback_type()
          }
        }
      }).call(this, r("543d")["default"])
    },
    "991a": function (e, t, r) {
      "use strict";
      r.r(t),
        function (e) {
          r("6cdc"), r("66fd");
          var t = r("2fb6");
          wx.__webpack_require_UNI_MP_PLUGIN__ = r, e(t["a"])
        }.call(this, r("543d")["createPage"])
    },
    b2d3: function (e, t, r) {},
    cde0: function (e, t, r) {
      "use strict";
      var n = r("fa0b"),
        o = r.n(n);
      o.a
    },
    fa0b: function (e, t, r) {}
  },
  [
    ["991a", "common/runtime", "common/vendor"]
  ]
]);