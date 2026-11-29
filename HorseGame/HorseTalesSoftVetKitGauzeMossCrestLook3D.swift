import SceneKit
import UIKit

/// Soft HT SoftVetKitGauzeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitGauzeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLNBlooms(on: root)
        addHLNStems(on: root)
        addHLNLeaves(on: root)
        addHLNBees(on: root)
        addHLNDew(on: root)
        addHLNGrass(on: root)
        addHLNButterfly(on: root)
        addHLNStone(on: root)
        addHLNSoil(on: root)
        addHLNCloth(on: root)
        addHLNBase(on: root)
        addHLNShadow(on: root)
        polishSoftVetKitGauzeMossCrestMaterials(on: root)
    }

    private static func addHLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitGauzeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLNStems(on root: SCNNode) {
        if root.childNode(withName: "htHLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitGauzeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitGauzeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLNBees(on root: SCNNode) {
        if root.childNode(withName: "htHLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitGauzeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLNDew(on root: SCNNode) {
        if root.childNode(withName: "htHLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitGauzeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitGauzeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitGauzeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLNStone(on root: SCNNode) {
        if root.childNode(withName: "htHLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitGauzeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitGauzeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitGauzeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLNBase(on root: SCNNode) {
        if root.childNode(withName: "htHLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitGauzeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitGauzeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitGauzeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
