import SceneKit
import UIKit

/// Soft HT SoftVetKitNeedleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitNeedleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLKBlooms(on: root)
        addHLKStems(on: root)
        addHLKLeaves(on: root)
        addHLKBees(on: root)
        addHLKDew(on: root)
        addHLKGrass(on: root)
        addHLKButterfly(on: root)
        addHLKStone(on: root)
        addHLKSoil(on: root)
        addHLKCloth(on: root)
        addHLKBase(on: root)
        addHLKShadow(on: root)
        polishSoftVetKitNeedleMossCrestMaterials(on: root)
    }

    private static func addHLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitNeedleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLKStems(on root: SCNNode) {
        if root.childNode(withName: "htHLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitNeedleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitNeedleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLKBees(on root: SCNNode) {
        if root.childNode(withName: "htHLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitNeedleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLKDew(on root: SCNNode) {
        if root.childNode(withName: "htHLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitNeedleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitNeedleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitNeedleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLKStone(on root: SCNNode) {
        if root.childNode(withName: "htHLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitNeedleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitNeedleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitNeedleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLKBase(on root: SCNNode) {
        if root.childNode(withName: "htHLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitNeedleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitNeedleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitNeedleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
