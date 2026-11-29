import SceneKit
import UIKit

/// Soft HT Leadplant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLeadplantLook3D {

    static func applyAll(on root: SCNNode) {
        addLdpBlooms(on: root)
        addLdpStems(on: root)
        addLdpLeaves(on: root)
        addLdpBees(on: root)
        addLdpDew(on: root)
        addLdpGrass(on: root)
        addLdpButterfly(on: root)
        addLdpStone(on: root)
        addLdpSoil(on: root)
        addLdpCloth(on: root)
        addLdpBase(on: root)
        addLdpShadow(on: root)
        polishLeadplantMaterials(on: root)
    }

    private static func addLdpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLdpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.leadplantBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdpStems(on root: SCNNode) {
        if root.childNode(withName: "htLdpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.leadplantStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLdpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.leadplantLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.23, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLdpBees(on root: SCNNode) {
        if root.childNode(withName: "htLdpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.leadplantBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.3, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdpDew(on root: SCNNode) {
        if root.childNode(withName: "htLdpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.leadplantDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.11, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLdpGrass(on root: SCNNode) {
        if root.childNode(withName: "htLdpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.leadplantGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.22, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLdpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLdpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.leadplantButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.36, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdpStone(on root: SCNNode) {
        if root.childNode(withName: "htLdpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.leadplantStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdpSoil(on root: SCNNode) {
        if root.childNode(withName: "htLdpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.leadplantSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLdpCloth(on root: SCNNode) {
        if root.childNode(withName: "htLdpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.leadplantCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLdpBase(on root: SCNNode) {
        if root.childNode(withName: "htLdpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.leadplantBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLdpShadow(on root: SCNNode) {
        if root.childNode(withName: "htLdpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.leadplantShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLeadplantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
