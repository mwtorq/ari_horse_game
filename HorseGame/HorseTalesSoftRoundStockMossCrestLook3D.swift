import SceneKit
import UIKit

/// Soft HT SoftRoundStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEDBlooms(on: root)
        addCEDStems(on: root)
        addCEDLeaves(on: root)
        addCEDBees(on: root)
        addCEDDew(on: root)
        addCEDGrass(on: root)
        addCEDButterfly(on: root)
        addCEDStone(on: root)
        addCEDSoil(on: root)
        addCEDCloth(on: root)
        addCEDBase(on: root)
        addCEDShadow(on: root)
        polishSoftRoundStockMossCrestMaterials(on: root)
    }

    private static func addCEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEDStems(on root: SCNNode) {
        if root.childNode(withName: "htCEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEDBees(on root: SCNNode) {
        if root.childNode(withName: "htCEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEDDew(on root: SCNNode) {
        if root.childNode(withName: "htCEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEDStone(on root: SCNNode) {
        if root.childNode(withName: "htCEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEDBase(on root: SCNNode) {
        if root.childNode(withName: "htCEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
