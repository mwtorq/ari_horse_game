import SceneKit
import UIKit

/// Soft HT SoftNutmegCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNutmegCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtmBlooms(on: root)
        addNtmStems(on: root)
        addNtmLeaves(on: root)
        addNtmBees(on: root)
        addNtmDew(on: root)
        addNtmGrass(on: root)
        addNtmButterfly(on: root)
        addNtmStone(on: root)
        addNtmSoil(on: root)
        addNtmCloth(on: root)
        addNtmBase(on: root)
        addNtmShadow(on: root)
        polishSoftNutmegCrestMaterials(on: root)
    }

    private static func addNtmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNutmegCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtmStems(on root: SCNNode) {
        if root.childNode(withName: "htNtmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNutmegCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNutmegCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtmBees(on root: SCNNode) {
        if root.childNode(withName: "htNtmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNutmegCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtmDew(on root: SCNNode) {
        if root.childNode(withName: "htNtmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNutmegCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtmGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNutmegCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNutmegCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtmStone(on root: SCNNode) {
        if root.childNode(withName: "htNtmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNutmegCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtmSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNutmegCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtmCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNutmegCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtmBase(on root: SCNNode) {
        if root.childNode(withName: "htNtmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNutmegCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtmShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNutmegCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNutmegCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
