import SceneKit
import UIKit

/// Soft HT SoftFarrierLevelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierLevelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNJBlooms(on: root)
        addHNJStems(on: root)
        addHNJLeaves(on: root)
        addHNJBees(on: root)
        addHNJDew(on: root)
        addHNJGrass(on: root)
        addHNJButterfly(on: root)
        addHNJStone(on: root)
        addHNJSoil(on: root)
        addHNJCloth(on: root)
        addHNJBase(on: root)
        addHNJShadow(on: root)
        polishSoftFarrierLevelMossCrestMaterials(on: root)
    }

    private static func addHNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierLevelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNJStems(on root: SCNNode) {
        if root.childNode(withName: "htHNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierLevelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierLevelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNJBees(on root: SCNNode) {
        if root.childNode(withName: "htHNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierLevelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNJDew(on root: SCNNode) {
        if root.childNode(withName: "htHNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierLevelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierLevelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierLevelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNJStone(on root: SCNNode) {
        if root.childNode(withName: "htHNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierLevelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierLevelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierLevelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNJBase(on root: SCNNode) {
        if root.childNode(withName: "htHNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierLevelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierLevelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierLevelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
