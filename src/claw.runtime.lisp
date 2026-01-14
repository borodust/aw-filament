(cl:in-package :filament)

(claw:defwrapper (:aw-filament-runtime
                  (:system :aw-filament/wrapper)
                  (:headers "filament/Engine.h"
                            "filament/Renderer.h"
                            "filament/View.h"
                            "filament/Scene.h"
                            "filament/Camera.h"
                            "filament/Viewport.h"
                            "filament/RenderableManager.h"
                            "filament/TransformManager.h"
                            "filament/LightManager.h"
                            "filament/Frustum.h"
                            "filament/Skybox.h"
                            "filament/IndirectLight.h"

                            "filament/VertexBuffer.h"
                            "filament/IndexBuffer.h"
                            "filament/Material.h"
                            "filament/MaterialInstance.h"

                            "filament/Texture.h"
                            "filament/TextureSampler.h"
                            "backend/PixelBufferDescriptor.h"

                            "utils/EntityManager.h"

                            "math/mathfwd.h"
                            "math/fast.h"
                            "math/half.h"
                            "math/mat2.h"
                            "math/mat3.h"
                            "math/mat4.h"
                            "math/mathfwd.h"
                            "math/norm.h"
                            "math/quat.h"
                            "math/scalar.h"
                            "math/TMatHelpers.h"
                            "math/TQuatHelpers.h"
                            "math/TVecHelpers.h"
                            "math/vec2.h"
                            "math/vec3.h"
                            "math/vec4.h"

                            ;; UI
                            "filagui/ImGuiHelper.h"

                            ;; GLTF
                            "gltfio/AssetLoader.h"
                            "gltfio/MaterialProvider.h"
                            "gltfio/ResourceLoader.h"
                            "gltfio/Animator.h"

                            ;; Image
                            "ktxreader/Ktx2Reader.h"

                            ;; Utils
                            "AwRuntimeUtils.h")
                  (:includes :filament-includes :backend-includes
                             :util-includes :math-includes
                             :filabridge-includes :filagui-includes
                             :gltfio-includes :ktxreader-includes
                             :runtime-utils-includes)
                  (:instantiate #'instantiate-some)
                  (:targets ((:and :x86-64 :linux) "x86_64-pc-linux-gnu")
                            ;; ((:and :aarch64 :android) "aarch64-linux-android")
                            ;; ((:and :x86-64 :windows) "x86_64-w64-mingw32")
                            )
                  (:persistent t
                   :bindings-path "bindings/runtime/"
                   :depends-on (:claw-utils))
                  (:language :c++)
                  (:standard "c++20")
                  (:include-definitions "^filament::"
                                        "^utils::Entity"
                                        "^FILAMENT_"

                                        "^filagui::ImGuiHelper"
                                        "^utils::Path"

                                        "^gltfio::"

                                        "^ktxreader::"

                                        "^aw::filament::runtime::util")
                  (:exclude-definitions "^utils::FixedCapacityVector.*"
                                        "::StringLiteral"
                                        "AssetLoader::getNodeManager"
                                        "::includeCallback"
                                        "::function<"
                                        "::T.*Operators<.*half.*>"
                                        "::fp32"
                                        "fp.*::bits$"
                                        "::_"
                                        "std::nullptr_t"))
  :in-package :%filament
  :trim-enum-prefix t
  :recognize-bitfields t
  :recognize-strings t
  :ignore-entities (filament::ignore-uninstantiable)
  :with-adapter (:static
                 :path "src/lib/adapter/runtime/adapter.cxx")
  :override-types ((:string claw-utils:claw-string)
                   (:pointer claw-utils:claw-pointer))
  :symbolicate-names (:by-removing-prefixes "filament::" "FILAMENT_"
                                            "filagui::" "FILAGUI_"))
