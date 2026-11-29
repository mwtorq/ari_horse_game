import SceneKit
import UIKit

/// Soft HT SoftArenaRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWquBlooms(on: root)
        addWquStems(on: root)
        addWquLeaves(on: root)
        addWquBees(on: root)
        addWquDew(on: root)
        addWquGrass(on: root)
        addWquButterfly(on: root)
        addWquStone(on: root)
        addWquSoil(on: root)
        addWquCloth(on: root)
        addWquBase(on: root)
        addWquShadow(on: root)
        polishSoftArenaRailMossCrestMaterials(on: root)
    }

    private static func addWquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWquStems(on root: SCNNode) {
        if root.childNode(withName: "htWquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWquBees(on root: SCNNode) {
        if root.childNode(withName: "htWquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWquDew(on root: SCNNode) {
        if root.childNode(withName: "htWquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWquGrass(on root: SCNNode) {
        if root.childNode(withName: "htWquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWquStone(on root: SCNNode) {
        if root.childNode(withName: "htWquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWquSoil(on root: SCNNode) {
        if root.childNode(withName: "htWquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWquCloth(on root: SCNNode) {
        if root.childNode(withName: "htWquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWquBase(on root: SCNNode) {
        if root.childNode(withName: "htWquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWquShadow(on root: SCNNode) {
        if root.childNode(withName: "htWquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWquShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
