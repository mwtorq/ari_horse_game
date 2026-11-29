import SceneKit
import UIKit

/// Soft HT SoftEyeHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEWBlooms(on: root)
        addKEWStems(on: root)
        addKEWLeaves(on: root)
        addKEWBees(on: root)
        addKEWDew(on: root)
        addKEWGrass(on: root)
        addKEWButterfly(on: root)
        addKEWStone(on: root)
        addKEWSoil(on: root)
        addKEWCloth(on: root)
        addKEWBase(on: root)
        addKEWShadow(on: root)
        polishSoftEyeHookBarnMossCrestMaterials(on: root)
    }

    private static func addKEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEWStems(on root: SCNNode) {
        if root.childNode(withName: "htKEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEWBees(on root: SCNNode) {
        if root.childNode(withName: "htKEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEWDew(on root: SCNNode) {
        if root.childNode(withName: "htKEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEWStone(on root: SCNNode) {
        if root.childNode(withName: "htKEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEWBase(on root: SCNNode) {
        if root.childNode(withName: "htKEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEyeHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
