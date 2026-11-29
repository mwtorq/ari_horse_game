import SceneKit
import UIKit

/// Soft HT SoftChipmunkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipmunkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSfpBlooms(on: root)
        addSfpStems(on: root)
        addSfpLeaves(on: root)
        addSfpBees(on: root)
        addSfpDew(on: root)
        addSfpGrass(on: root)
        addSfpButterfly(on: root)
        addSfpStone(on: root)
        addSfpSoil(on: root)
        addSfpCloth(on: root)
        addSfpBase(on: root)
        addSfpShadow(on: root)
        polishSoftChipmunkMossCrestMaterials(on: root)
    }

    private static func addSfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipmunkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfpStems(on root: SCNNode) {
        if root.childNode(withName: "htSfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipmunkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipmunkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfpBees(on root: SCNNode) {
        if root.childNode(withName: "htSfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipmunkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfpDew(on root: SCNNode) {
        if root.childNode(withName: "htSfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipmunkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipmunkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipmunkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfpStone(on root: SCNNode) {
        if root.childNode(withName: "htSfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipmunkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipmunkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipmunkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfpBase(on root: SCNNode) {
        if root.childNode(withName: "htSfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipmunkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfpShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipmunkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipmunkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
