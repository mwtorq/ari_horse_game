import SceneKit
import UIKit

/// Soft HT SoftHummockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHummockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXamBlooms(on: root)
        addXamStems(on: root)
        addXamLeaves(on: root)
        addXamBees(on: root)
        addXamDew(on: root)
        addXamGrass(on: root)
        addXamButterfly(on: root)
        addXamStone(on: root)
        addXamSoil(on: root)
        addXamCloth(on: root)
        addXamBase(on: root)
        addXamShadow(on: root)
        polishSoftHummockMossCrestMaterials(on: root)
    }

    private static func addXamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHummockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXamStems(on root: SCNNode) {
        if root.childNode(withName: "htXamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHummockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHummockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXamBees(on root: SCNNode) {
        if root.childNode(withName: "htXamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHummockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXamDew(on root: SCNNode) {
        if root.childNode(withName: "htXamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHummockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXamGrass(on root: SCNNode) {
        if root.childNode(withName: "htXamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHummockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHummockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXamStone(on root: SCNNode) {
        if root.childNode(withName: "htXamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHummockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXamSoil(on root: SCNNode) {
        if root.childNode(withName: "htXamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHummockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXamCloth(on root: SCNNode) {
        if root.childNode(withName: "htXamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHummockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXamBase(on root: SCNNode) {
        if root.childNode(withName: "htXamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHummockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXamShadow(on root: SCNNode) {
        if root.childNode(withName: "htXamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXamShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHummockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHummockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
