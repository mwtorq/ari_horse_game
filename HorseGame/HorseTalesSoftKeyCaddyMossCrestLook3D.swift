import SceneKit
import UIKit

/// Soft HT SoftKeyCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeyCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTZBlooms(on: root)
        addDTZStems(on: root)
        addDTZLeaves(on: root)
        addDTZBees(on: root)
        addDTZDew(on: root)
        addDTZGrass(on: root)
        addDTZButterfly(on: root)
        addDTZStone(on: root)
        addDTZSoil(on: root)
        addDTZCloth(on: root)
        addDTZBase(on: root)
        addDTZShadow(on: root)
        polishSoftKeyCaddyMossCrestMaterials(on: root)
    }

    private static func addDTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeyCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTZStems(on root: SCNNode) {
        if root.childNode(withName: "htDTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeyCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeyCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTZBees(on root: SCNNode) {
        if root.childNode(withName: "htDTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeyCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTZDew(on root: SCNNode) {
        if root.childNode(withName: "htDTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeyCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeyCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeyCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTZStone(on root: SCNNode) {
        if root.childNode(withName: "htDTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeyCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKeyCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKeyCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTZBase(on root: SCNNode) {
        if root.childNode(withName: "htDTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKeyCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKeyCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeyCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
