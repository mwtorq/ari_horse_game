import SceneKit
import UIKit

/// Soft HT SoftLeadPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKNBlooms(on: root)
        addGKNStems(on: root)
        addGKNLeaves(on: root)
        addGKNBees(on: root)
        addGKNDew(on: root)
        addGKNGrass(on: root)
        addGKNButterfly(on: root)
        addGKNStone(on: root)
        addGKNSoil(on: root)
        addGKNCloth(on: root)
        addGKNBase(on: root)
        addGKNShadow(on: root)
        polishSoftLeadPadBarnMossCrestMaterials(on: root)
    }

    private static func addGKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKNStems(on root: SCNNode) {
        if root.childNode(withName: "htGKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKNBees(on root: SCNNode) {
        if root.childNode(withName: "htGKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKNDew(on root: SCNNode) {
        if root.childNode(withName: "htGKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKNStone(on root: SCNNode) {
        if root.childNode(withName: "htGKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKNBase(on root: SCNNode) {
        if root.childNode(withName: "htGKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
