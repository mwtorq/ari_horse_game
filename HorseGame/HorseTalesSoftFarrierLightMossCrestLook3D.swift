import SceneKit
import UIKit

/// Soft HT SoftFarrierLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNLBlooms(on: root)
        addHNLStems(on: root)
        addHNLLeaves(on: root)
        addHNLBees(on: root)
        addHNLDew(on: root)
        addHNLGrass(on: root)
        addHNLButterfly(on: root)
        addHNLStone(on: root)
        addHNLSoil(on: root)
        addHNLCloth(on: root)
        addHNLBase(on: root)
        addHNLShadow(on: root)
        polishSoftFarrierLightMossCrestMaterials(on: root)
    }

    private static func addHNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNLStems(on root: SCNNode) {
        if root.childNode(withName: "htHNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNLBees(on root: SCNNode) {
        if root.childNode(withName: "htHNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNLDew(on root: SCNNode) {
        if root.childNode(withName: "htHNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNLStone(on root: SCNNode) {
        if root.childNode(withName: "htHNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNLBase(on root: SCNNode) {
        if root.childNode(withName: "htHNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
