import SceneKit
import UIKit

/// Soft HT SoftWestNileVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWestNileVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKLBlooms(on: root)
        addCKLStems(on: root)
        addCKLLeaves(on: root)
        addCKLBees(on: root)
        addCKLDew(on: root)
        addCKLGrass(on: root)
        addCKLButterfly(on: root)
        addCKLStone(on: root)
        addCKLSoil(on: root)
        addCKLCloth(on: root)
        addCKLBase(on: root)
        addCKLShadow(on: root)
        polishSoftWestNileVacMossCrestMaterials(on: root)
    }

    private static func addCKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWestNileVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKLStems(on root: SCNNode) {
        if root.childNode(withName: "htCKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWestNileVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWestNileVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKLBees(on root: SCNNode) {
        if root.childNode(withName: "htCKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWestNileVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKLDew(on root: SCNNode) {
        if root.childNode(withName: "htCKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWestNileVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWestNileVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWestNileVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKLStone(on root: SCNNode) {
        if root.childNode(withName: "htCKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWestNileVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWestNileVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWestNileVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKLBase(on root: SCNNode) {
        if root.childNode(withName: "htCKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWestNileVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWestNileVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWestNileVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
