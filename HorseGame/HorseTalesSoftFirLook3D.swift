import SceneKit
import UIKit

/// Soft HT SoftFir accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirLook3D {

    static func applyAll(on root: SCNNode) {
        addSfiBlooms(on: root)
        addSfiStems(on: root)
        addSfiLeaves(on: root)
        addSfiBees(on: root)
        addSfiDew(on: root)
        addSfiGrass(on: root)
        addSfiButterfly(on: root)
        addSfiStone(on: root)
        addSfiSoil(on: root)
        addSfiCloth(on: root)
        addSfiBase(on: root)
        addSfiShadow(on: root)
        polishSoftFirMaterials(on: root)
    }

    private static func addSfiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfiStems(on root: SCNNode) {
        if root.childNode(withName: "htSfiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfiBees(on root: SCNNode) {
        if root.childNode(withName: "htSfiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfiDew(on root: SCNNode) {
        if root.childNode(withName: "htSfiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfiStone(on root: SCNNode) {
        if root.childNode(withName: "htSfiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfiBase(on root: SCNNode) {
        if root.childNode(withName: "htSfiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
