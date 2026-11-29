import SceneKit
import UIKit

/// Soft HT SoftAuroraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAuroraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZoyBlooms(on: root)
        addZoyStems(on: root)
        addZoyLeaves(on: root)
        addZoyBees(on: root)
        addZoyDew(on: root)
        addZoyGrass(on: root)
        addZoyButterfly(on: root)
        addZoyStone(on: root)
        addZoySoil(on: root)
        addZoyCloth(on: root)
        addZoyBase(on: root)
        addZoyShadow(on: root)
        polishSoftAuroraMossCrestMaterials(on: root)
    }

    private static func addZoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAuroraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZoyStems(on root: SCNNode) {
        if root.childNode(withName: "htZoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAuroraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAuroraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZoyBees(on root: SCNNode) {
        if root.childNode(withName: "htZoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAuroraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZoyDew(on root: SCNNode) {
        if root.childNode(withName: "htZoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAuroraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htZoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAuroraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAuroraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZoyStone(on root: SCNNode) {
        if root.childNode(withName: "htZoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAuroraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZoySoil(on root: SCNNode) {
        if root.childNode(withName: "htZoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoySoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAuroraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htZoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAuroraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZoyBase(on root: SCNNode) {
        if root.childNode(withName: "htZoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAuroraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htZoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZoyShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAuroraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAuroraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
