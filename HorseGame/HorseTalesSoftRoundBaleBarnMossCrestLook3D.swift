import SceneKit
import UIKit

/// Soft HT SoftRoundBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPJBlooms(on: root)
        addFPJStems(on: root)
        addFPJLeaves(on: root)
        addFPJBees(on: root)
        addFPJDew(on: root)
        addFPJGrass(on: root)
        addFPJButterfly(on: root)
        addFPJStone(on: root)
        addFPJSoil(on: root)
        addFPJCloth(on: root)
        addFPJBase(on: root)
        addFPJShadow(on: root)
        polishSoftRoundBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPJStems(on root: SCNNode) {
        if root.childNode(withName: "htFPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPJBees(on root: SCNNode) {
        if root.childNode(withName: "htFPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPJDew(on root: SCNNode) {
        if root.childNode(withName: "htFPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPJStone(on root: SCNNode) {
        if root.childNode(withName: "htFPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPJBase(on root: SCNNode) {
        if root.childNode(withName: "htFPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
