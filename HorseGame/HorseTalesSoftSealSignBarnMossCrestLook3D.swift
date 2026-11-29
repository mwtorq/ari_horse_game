import SceneKit
import UIKit

/// Soft HT SoftSealSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKJBlooms(on: root)
        addJKJStems(on: root)
        addJKJLeaves(on: root)
        addJKJBees(on: root)
        addJKJDew(on: root)
        addJKJGrass(on: root)
        addJKJButterfly(on: root)
        addJKJStone(on: root)
        addJKJSoil(on: root)
        addJKJCloth(on: root)
        addJKJBase(on: root)
        addJKJShadow(on: root)
        polishSoftSealSignBarnMossCrestMaterials(on: root)
    }

    private static func addJKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKJStems(on root: SCNNode) {
        if root.childNode(withName: "htJKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKJBees(on root: SCNNode) {
        if root.childNode(withName: "htJKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKJDew(on root: SCNNode) {
        if root.childNode(withName: "htJKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKJStone(on root: SCNNode) {
        if root.childNode(withName: "htJKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKJBase(on root: SCNNode) {
        if root.childNode(withName: "htJKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
