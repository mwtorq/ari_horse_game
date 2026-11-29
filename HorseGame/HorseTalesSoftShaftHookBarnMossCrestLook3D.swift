import SceneKit
import UIKit

/// Soft HT SoftShaftHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGCBlooms(on: root)
        addKGCStems(on: root)
        addKGCLeaves(on: root)
        addKGCBees(on: root)
        addKGCDew(on: root)
        addKGCGrass(on: root)
        addKGCButterfly(on: root)
        addKGCStone(on: root)
        addKGCSoil(on: root)
        addKGCCloth(on: root)
        addKGCBase(on: root)
        addKGCShadow(on: root)
        polishSoftShaftHookBarnMossCrestMaterials(on: root)
    }

    private static func addKGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGCStems(on root: SCNNode) {
        if root.childNode(withName: "htKGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGCBees(on root: SCNNode) {
        if root.childNode(withName: "htKGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGCDew(on root: SCNNode) {
        if root.childNode(withName: "htKGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGCStone(on root: SCNNode) {
        if root.childNode(withName: "htKGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGCBase(on root: SCNNode) {
        if root.childNode(withName: "htKGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
