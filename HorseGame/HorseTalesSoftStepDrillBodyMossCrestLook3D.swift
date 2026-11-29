import SceneKit
import UIKit

/// Soft HT SoftStepDrillBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStepDrillBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVHBlooms(on: root)
        addEVHStems(on: root)
        addEVHLeaves(on: root)
        addEVHBees(on: root)
        addEVHDew(on: root)
        addEVHGrass(on: root)
        addEVHButterfly(on: root)
        addEVHStone(on: root)
        addEVHSoil(on: root)
        addEVHCloth(on: root)
        addEVHBase(on: root)
        addEVHShadow(on: root)
        polishSoftStepDrillBodyMossCrestMaterials(on: root)
    }

    private static func addEVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStepDrillBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVHStems(on root: SCNNode) {
        if root.childNode(withName: "htEVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStepDrillBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStepDrillBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVHBees(on root: SCNNode) {
        if root.childNode(withName: "htEVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStepDrillBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVHDew(on root: SCNNode) {
        if root.childNode(withName: "htEVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStepDrillBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStepDrillBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStepDrillBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVHStone(on root: SCNNode) {
        if root.childNode(withName: "htEVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStepDrillBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStepDrillBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStepDrillBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVHBase(on root: SCNNode) {
        if root.childNode(withName: "htEVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStepDrillBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStepDrillBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStepDrillBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
