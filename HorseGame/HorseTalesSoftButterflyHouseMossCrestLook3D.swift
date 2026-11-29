import SceneKit
import UIKit

/// Soft HT SoftButterflyHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWaeBlooms(on: root)
        addWaeStems(on: root)
        addWaeLeaves(on: root)
        addWaeBees(on: root)
        addWaeDew(on: root)
        addWaeGrass(on: root)
        addWaeButterfly(on: root)
        addWaeStone(on: root)
        addWaeSoil(on: root)
        addWaeCloth(on: root)
        addWaeBase(on: root)
        addWaeShadow(on: root)
        polishSoftButterflyHouseMossCrestMaterials(on: root)
    }

    private static func addWaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaeStems(on root: SCNNode) {
        if root.childNode(withName: "htWaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWaeBees(on root: SCNNode) {
        if root.childNode(withName: "htWaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaeDew(on root: SCNNode) {
        if root.childNode(withName: "htWaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htWaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaeStone(on root: SCNNode) {
        if root.childNode(withName: "htWaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htWaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButterflyHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htWaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButterflyHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaeBase(on root: SCNNode) {
        if root.childNode(withName: "htWaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButterflyHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htWaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButterflyHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
