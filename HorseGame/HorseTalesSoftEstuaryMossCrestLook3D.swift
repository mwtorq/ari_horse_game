import SceneKit
import UIKit

/// Soft HT SoftEstuaryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEstuaryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXpiBlooms(on: root)
        addXpiStems(on: root)
        addXpiLeaves(on: root)
        addXpiBees(on: root)
        addXpiDew(on: root)
        addXpiGrass(on: root)
        addXpiButterfly(on: root)
        addXpiStone(on: root)
        addXpiSoil(on: root)
        addXpiCloth(on: root)
        addXpiBase(on: root)
        addXpiShadow(on: root)
        polishSoftEstuaryMossCrestMaterials(on: root)
    }

    private static func addXpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEstuaryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpiStems(on root: SCNNode) {
        if root.childNode(withName: "htXpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEstuaryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEstuaryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXpiBees(on root: SCNNode) {
        if root.childNode(withName: "htXpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEstuaryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpiDew(on root: SCNNode) {
        if root.childNode(withName: "htXpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEstuaryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEstuaryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEstuaryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpiStone(on root: SCNNode) {
        if root.childNode(withName: "htXpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEstuaryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEstuaryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEstuaryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpiBase(on root: SCNNode) {
        if root.childNode(withName: "htXpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEstuaryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEstuaryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEstuaryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
