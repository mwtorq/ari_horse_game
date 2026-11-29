import SceneKit
import UIKit

/// Soft HT SoftMourningDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMourningDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMXBlooms(on: root)
        addBMXStems(on: root)
        addBMXLeaves(on: root)
        addBMXBees(on: root)
        addBMXDew(on: root)
        addBMXGrass(on: root)
        addBMXButterfly(on: root)
        addBMXStone(on: root)
        addBMXSoil(on: root)
        addBMXCloth(on: root)
        addBMXBase(on: root)
        addBMXShadow(on: root)
        polishSoftMourningDoveMossCrestMaterials(on: root)
    }

    private static func addBMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMourningDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMXStems(on root: SCNNode) {
        if root.childNode(withName: "htBMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMourningDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMourningDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMXBees(on root: SCNNode) {
        if root.childNode(withName: "htBMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMourningDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMXDew(on root: SCNNode) {
        if root.childNode(withName: "htBMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMourningDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMourningDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMourningDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMXStone(on root: SCNNode) {
        if root.childNode(withName: "htBMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMourningDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMourningDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMourningDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMXBase(on root: SCNNode) {
        if root.childNode(withName: "htBMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMourningDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMourningDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMourningDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
