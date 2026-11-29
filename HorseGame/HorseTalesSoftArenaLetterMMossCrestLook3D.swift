import SceneKit
import UIKit

/// Soft HT SoftArenaLetterMMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterMMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMXBlooms(on: root)
        addFMXStems(on: root)
        addFMXLeaves(on: root)
        addFMXBees(on: root)
        addFMXDew(on: root)
        addFMXGrass(on: root)
        addFMXButterfly(on: root)
        addFMXStone(on: root)
        addFMXSoil(on: root)
        addFMXCloth(on: root)
        addFMXBase(on: root)
        addFMXShadow(on: root)
        polishSoftArenaLetterMMossCrestMaterials(on: root)
    }

    private static func addFMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterMMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMXStems(on root: SCNNode) {
        if root.childNode(withName: "htFMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterMMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterMMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMXBees(on root: SCNNode) {
        if root.childNode(withName: "htFMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterMMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMXDew(on root: SCNNode) {
        if root.childNode(withName: "htFMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterMMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterMMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterMMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMXStone(on root: SCNNode) {
        if root.childNode(withName: "htFMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterMMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArenaLetterMMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArenaLetterMMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMXBase(on root: SCNNode) {
        if root.childNode(withName: "htFMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArenaLetterMMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArenaLetterMMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterMMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
