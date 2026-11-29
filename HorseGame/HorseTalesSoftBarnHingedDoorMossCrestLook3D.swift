import SceneKit
import UIKit

/// Soft HT SoftBarnHingedDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnHingedDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOKBlooms(on: root)
        addGOKStems(on: root)
        addGOKLeaves(on: root)
        addGOKBees(on: root)
        addGOKDew(on: root)
        addGOKGrass(on: root)
        addGOKButterfly(on: root)
        addGOKStone(on: root)
        addGOKSoil(on: root)
        addGOKCloth(on: root)
        addGOKBase(on: root)
        addGOKShadow(on: root)
        polishSoftBarnHingedDoorMossCrestMaterials(on: root)
    }

    private static func addGOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnHingedDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOKStems(on root: SCNNode) {
        if root.childNode(withName: "htGOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnHingedDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnHingedDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOKBees(on root: SCNNode) {
        if root.childNode(withName: "htGOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnHingedDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOKDew(on root: SCNNode) {
        if root.childNode(withName: "htGOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnHingedDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnHingedDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnHingedDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOKStone(on root: SCNNode) {
        if root.childNode(withName: "htGOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnHingedDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnHingedDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnHingedDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOKBase(on root: SCNNode) {
        if root.childNode(withName: "htGOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnHingedDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnHingedDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnHingedDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
