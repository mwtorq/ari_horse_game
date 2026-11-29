import SceneKit
import UIKit

/// Soft HT SoftRollFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTJBlooms(on: root)
        addJTJStems(on: root)
        addJTJLeaves(on: root)
        addJTJBees(on: root)
        addJTJDew(on: root)
        addJTJGrass(on: root)
        addJTJButterfly(on: root)
        addJTJStone(on: root)
        addJTJSoil(on: root)
        addJTJCloth(on: root)
        addJTJBase(on: root)
        addJTJShadow(on: root)
        polishSoftRollFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTJStems(on root: SCNNode) {
        if root.childNode(withName: "htJTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTJBees(on root: SCNNode) {
        if root.childNode(withName: "htJTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTJDew(on root: SCNNode) {
        if root.childNode(withName: "htJTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTJStone(on root: SCNNode) {
        if root.childNode(withName: "htJTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTJBase(on root: SCNNode) {
        if root.childNode(withName: "htJTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
