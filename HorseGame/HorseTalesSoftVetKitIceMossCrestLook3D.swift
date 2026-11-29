import SceneKit
import UIKit

/// Soft HT SoftVetKitIceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitIceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMHBlooms(on: root)
        addHMHStems(on: root)
        addHMHLeaves(on: root)
        addHMHBees(on: root)
        addHMHDew(on: root)
        addHMHGrass(on: root)
        addHMHButterfly(on: root)
        addHMHStone(on: root)
        addHMHSoil(on: root)
        addHMHCloth(on: root)
        addHMHBase(on: root)
        addHMHShadow(on: root)
        polishSoftVetKitIceMossCrestMaterials(on: root)
    }

    private static func addHMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitIceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMHStems(on root: SCNNode) {
        if root.childNode(withName: "htHMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitIceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitIceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMHBees(on root: SCNNode) {
        if root.childNode(withName: "htHMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitIceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMHDew(on root: SCNNode) {
        if root.childNode(withName: "htHMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitIceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitIceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitIceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMHStone(on root: SCNNode) {
        if root.childNode(withName: "htHMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitIceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitIceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitIceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMHBase(on root: SCNNode) {
        if root.childNode(withName: "htHMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitIceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitIceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitIceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
