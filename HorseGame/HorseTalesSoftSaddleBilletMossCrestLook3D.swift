import SceneKit
import UIKit

/// Soft HT SoftSaddleBilletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleBilletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPJBlooms(on: root)
        addHPJStems(on: root)
        addHPJLeaves(on: root)
        addHPJBees(on: root)
        addHPJDew(on: root)
        addHPJGrass(on: root)
        addHPJButterfly(on: root)
        addHPJStone(on: root)
        addHPJSoil(on: root)
        addHPJCloth(on: root)
        addHPJBase(on: root)
        addHPJShadow(on: root)
        polishSoftSaddleBilletMossCrestMaterials(on: root)
    }

    private static func addHPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleBilletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPJStems(on root: SCNNode) {
        if root.childNode(withName: "htHPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleBilletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleBilletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPJBees(on root: SCNNode) {
        if root.childNode(withName: "htHPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleBilletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPJDew(on root: SCNNode) {
        if root.childNode(withName: "htHPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleBilletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleBilletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleBilletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPJStone(on root: SCNNode) {
        if root.childNode(withName: "htHPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleBilletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleBilletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleBilletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPJBase(on root: SCNNode) {
        if root.childNode(withName: "htHPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleBilletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleBilletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleBilletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
