import SceneKit
import UIKit

/// Soft HT SoftAwardHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJACBlooms(on: root)
        addJACStems(on: root)
        addJACLeaves(on: root)
        addJACBees(on: root)
        addJACDew(on: root)
        addJACGrass(on: root)
        addJACButterfly(on: root)
        addJACStone(on: root)
        addJACSoil(on: root)
        addJACCloth(on: root)
        addJACBase(on: root)
        addJACShadow(on: root)
        polishSoftAwardHookBarnMossCrestMaterials(on: root)
    }

    private static func addJACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJACStems(on root: SCNNode) {
        if root.childNode(withName: "htJACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJACBees(on root: SCNNode) {
        if root.childNode(withName: "htJACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJACDew(on root: SCNNode) {
        if root.childNode(withName: "htJACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJACGrass(on root: SCNNode) {
        if root.childNode(withName: "htJACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJACStone(on root: SCNNode) {
        if root.childNode(withName: "htJACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJACSoil(on root: SCNNode) {
        if root.childNode(withName: "htJACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJACCloth(on root: SCNNode) {
        if root.childNode(withName: "htJACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJACBase(on root: SCNNode) {
        if root.childNode(withName: "htJACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJACShadow(on root: SCNNode) {
        if root.childNode(withName: "htJACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJACShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
