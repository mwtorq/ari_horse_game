import SceneKit
import UIKit

/// Soft HT SoftWeldingTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJRBlooms(on: root)
        addEJRStems(on: root)
        addEJRLeaves(on: root)
        addEJRBees(on: root)
        addEJRDew(on: root)
        addEJRGrass(on: root)
        addEJRButterfly(on: root)
        addEJRStone(on: root)
        addEJRSoil(on: root)
        addEJRCloth(on: root)
        addEJRBase(on: root)
        addEJRShadow(on: root)
        polishSoftWeldingTableMossCrestMaterials(on: root)
    }

    private static func addEJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJRStems(on root: SCNNode) {
        if root.childNode(withName: "htEJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJRBees(on root: SCNNode) {
        if root.childNode(withName: "htEJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJRDew(on root: SCNNode) {
        if root.childNode(withName: "htEJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJRStone(on root: SCNNode) {
        if root.childNode(withName: "htEJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJRBase(on root: SCNNode) {
        if root.childNode(withName: "htEJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
