import SceneKit
import UIKit

/// Soft HT SoftMayflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMayflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKbpBlooms(on: root)
        addKbpStems(on: root)
        addKbpLeaves(on: root)
        addKbpBees(on: root)
        addKbpDew(on: root)
        addKbpGrass(on: root)
        addKbpButterfly(on: root)
        addKbpStone(on: root)
        addKbpSoil(on: root)
        addKbpCloth(on: root)
        addKbpBase(on: root)
        addKbpShadow(on: root)
        polishSoftMayflyMossCrestMaterials(on: root)
    }

    private static func addKbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMayflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbpStems(on root: SCNNode) {
        if root.childNode(withName: "htKbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMayflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMayflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKbpBees(on root: SCNNode) {
        if root.childNode(withName: "htKbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMayflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbpDew(on root: SCNNode) {
        if root.childNode(withName: "htKbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMayflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htKbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMayflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMayflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbpStone(on root: SCNNode) {
        if root.childNode(withName: "htKbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMayflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htKbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMayflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htKbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMayflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbpBase(on root: SCNNode) {
        if root.childNode(withName: "htKbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMayflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htKbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbpShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMayflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMayflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
