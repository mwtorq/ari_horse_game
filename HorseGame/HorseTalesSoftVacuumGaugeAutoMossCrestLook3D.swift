import SceneKit
import UIKit

/// Soft HT SoftVacuumGaugeAutoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVacuumGaugeAutoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDBBlooms(on: root)
        addEDBStems(on: root)
        addEDBLeaves(on: root)
        addEDBBees(on: root)
        addEDBDew(on: root)
        addEDBGrass(on: root)
        addEDBButterfly(on: root)
        addEDBStone(on: root)
        addEDBSoil(on: root)
        addEDBCloth(on: root)
        addEDBBase(on: root)
        addEDBShadow(on: root)
        polishSoftVacuumGaugeAutoMossCrestMaterials(on: root)
    }

    private static func addEDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVacuumGaugeAutoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDBStems(on root: SCNNode) {
        if root.childNode(withName: "htEDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVacuumGaugeAutoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVacuumGaugeAutoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDBBees(on root: SCNNode) {
        if root.childNode(withName: "htEDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVacuumGaugeAutoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDBDew(on root: SCNNode) {
        if root.childNode(withName: "htEDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVacuumGaugeAutoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVacuumGaugeAutoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVacuumGaugeAutoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDBStone(on root: SCNNode) {
        if root.childNode(withName: "htEDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVacuumGaugeAutoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumGaugeAutoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumGaugeAutoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDBBase(on root: SCNNode) {
        if root.childNode(withName: "htEDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumGaugeAutoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVacuumGaugeAutoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVacuumGaugeAutoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
