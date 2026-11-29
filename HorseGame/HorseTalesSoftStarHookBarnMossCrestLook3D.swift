import SceneKit
import UIKit

/// Soft HT SoftStarHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQCBlooms(on: root)
        addJQCStems(on: root)
        addJQCLeaves(on: root)
        addJQCBees(on: root)
        addJQCDew(on: root)
        addJQCGrass(on: root)
        addJQCButterfly(on: root)
        addJQCStone(on: root)
        addJQCSoil(on: root)
        addJQCCloth(on: root)
        addJQCBase(on: root)
        addJQCShadow(on: root)
        polishSoftStarHookBarnMossCrestMaterials(on: root)
    }

    private static func addJQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQCStems(on root: SCNNode) {
        if root.childNode(withName: "htJQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQCBees(on root: SCNNode) {
        if root.childNode(withName: "htJQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQCDew(on root: SCNNode) {
        if root.childNode(withName: "htJQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQCStone(on root: SCNNode) {
        if root.childNode(withName: "htJQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQCBase(on root: SCNNode) {
        if root.childNode(withName: "htJQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
