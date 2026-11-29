import SceneKit
import UIKit

/// Soft HT SoftLeadPonyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadPonyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJNBlooms(on: root)
        addGJNStems(on: root)
        addGJNLeaves(on: root)
        addGJNBees(on: root)
        addGJNDew(on: root)
        addGJNGrass(on: root)
        addGJNButterfly(on: root)
        addGJNStone(on: root)
        addGJNSoil(on: root)
        addGJNCloth(on: root)
        addGJNBase(on: root)
        addGJNShadow(on: root)
        polishSoftLeadPonyBarnMossCrestMaterials(on: root)
    }

    private static func addGJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadPonyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJNStems(on root: SCNNode) {
        if root.childNode(withName: "htGJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadPonyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadPonyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJNBees(on root: SCNNode) {
        if root.childNode(withName: "htGJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadPonyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJNDew(on root: SCNNode) {
        if root.childNode(withName: "htGJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadPonyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadPonyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadPonyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJNStone(on root: SCNNode) {
        if root.childNode(withName: "htGJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadPonyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadPonyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadPonyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJNBase(on root: SCNNode) {
        if root.childNode(withName: "htGJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadPonyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadPonyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadPonyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
