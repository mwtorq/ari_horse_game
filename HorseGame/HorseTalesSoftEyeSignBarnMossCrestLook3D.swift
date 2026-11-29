import SceneKit
import UIKit

/// Soft HT SoftEyeSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFHBlooms(on: root)
        addKFHStems(on: root)
        addKFHLeaves(on: root)
        addKFHBees(on: root)
        addKFHDew(on: root)
        addKFHGrass(on: root)
        addKFHButterfly(on: root)
        addKFHStone(on: root)
        addKFHSoil(on: root)
        addKFHCloth(on: root)
        addKFHBase(on: root)
        addKFHShadow(on: root)
        polishSoftEyeSignBarnMossCrestMaterials(on: root)
    }

    private static func addKFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFHStems(on root: SCNNode) {
        if root.childNode(withName: "htKFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFHBees(on root: SCNNode) {
        if root.childNode(withName: "htKFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFHDew(on root: SCNNode) {
        if root.childNode(withName: "htKFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFHStone(on root: SCNNode) {
        if root.childNode(withName: "htKFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFHBase(on root: SCNNode) {
        if root.childNode(withName: "htKFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
