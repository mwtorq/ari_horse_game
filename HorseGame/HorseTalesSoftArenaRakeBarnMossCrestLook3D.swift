import SceneKit
import UIKit

/// Soft HT SoftArenaRakeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaRakeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYYBlooms(on: root)
        addFYYStems(on: root)
        addFYYLeaves(on: root)
        addFYYBees(on: root)
        addFYYDew(on: root)
        addFYYGrass(on: root)
        addFYYButterfly(on: root)
        addFYYStone(on: root)
        addFYYSoil(on: root)
        addFYYCloth(on: root)
        addFYYBase(on: root)
        addFYYShadow(on: root)
        polishSoftArenaRakeBarnMossCrestMaterials(on: root)
    }

    private static func addFYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaRakeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYYStems(on root: SCNNode) {
        if root.childNode(withName: "htFYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaRakeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaRakeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYYBees(on root: SCNNode) {
        if root.childNode(withName: "htFYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaRakeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYYDew(on root: SCNNode) {
        if root.childNode(withName: "htFYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaRakeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaRakeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaRakeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYYStone(on root: SCNNode) {
        if root.childNode(withName: "htFYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaRakeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaRakeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaRakeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYYBase(on root: SCNNode) {
        if root.childNode(withName: "htFYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaRakeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaRakeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaRakeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
