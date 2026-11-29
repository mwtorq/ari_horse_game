import SceneKit
import UIKit

/// Soft HT SoftVetKitSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMKBlooms(on: root)
        addHMKStems(on: root)
        addHMKLeaves(on: root)
        addHMKBees(on: root)
        addHMKDew(on: root)
        addHMKGrass(on: root)
        addHMKButterfly(on: root)
        addHMKStone(on: root)
        addHMKSoil(on: root)
        addHMKCloth(on: root)
        addHMKBase(on: root)
        addHMKShadow(on: root)
        polishSoftVetKitSignMossCrestMaterials(on: root)
    }

    private static func addHMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMKStems(on root: SCNNode) {
        if root.childNode(withName: "htHMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMKBees(on root: SCNNode) {
        if root.childNode(withName: "htHMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMKDew(on root: SCNNode) {
        if root.childNode(withName: "htHMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMKStone(on root: SCNNode) {
        if root.childNode(withName: "htHMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMKBase(on root: SCNNode) {
        if root.childNode(withName: "htHMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
