import SceneKit
import UIKit

/// Soft HT SoftCatnip accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipLook3D {

    static func applyAll(on root: SCNNode) {
        addCnpBlooms(on: root)
        addCnpStems(on: root)
        addCnpLeaves(on: root)
        addCnpBees(on: root)
        addCnpDew(on: root)
        addCnpGrass(on: root)
        addCnpButterfly(on: root)
        addCnpStone(on: root)
        addCnpSoil(on: root)
        addCnpCloth(on: root)
        addCnpBase(on: root)
        addCnpShadow(on: root)
        polishSoftCatnipMaterials(on: root)
    }

    private static func addCnpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnpStems(on root: SCNNode) {
        if root.childNode(withName: "htCnpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnpBees(on root: SCNNode) {
        if root.childNode(withName: "htCnpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnpDew(on root: SCNNode) {
        if root.childNode(withName: "htCnpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnpStone(on root: SCNNode) {
        if root.childNode(withName: "htCnpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnpBase(on root: SCNNode) {
        if root.childNode(withName: "htCnpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
