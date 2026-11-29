import SceneKit
import UIKit

/// Soft HT SoftTreeSaverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeSaverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNRBlooms(on: root)
        addCNRStems(on: root)
        addCNRLeaves(on: root)
        addCNRBees(on: root)
        addCNRDew(on: root)
        addCNRGrass(on: root)
        addCNRButterfly(on: root)
        addCNRStone(on: root)
        addCNRSoil(on: root)
        addCNRCloth(on: root)
        addCNRBase(on: root)
        addCNRShadow(on: root)
        polishSoftTreeSaverMossCrestMaterials(on: root)
    }

    private static func addCNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeSaverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNRStems(on root: SCNNode) {
        if root.childNode(withName: "htCNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeSaverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeSaverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNRBees(on root: SCNNode) {
        if root.childNode(withName: "htCNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeSaverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNRDew(on root: SCNNode) {
        if root.childNode(withName: "htCNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeSaverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeSaverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeSaverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNRStone(on root: SCNNode) {
        if root.childNode(withName: "htCNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeSaverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeSaverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeSaverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNRBase(on root: SCNNode) {
        if root.childNode(withName: "htCNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeSaverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeSaverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeSaverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
