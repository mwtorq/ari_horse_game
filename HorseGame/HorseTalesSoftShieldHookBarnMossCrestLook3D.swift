import SceneKit
import UIKit

/// Soft HT SoftShieldHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOWBlooms(on: root)
        addJOWStems(on: root)
        addJOWLeaves(on: root)
        addJOWBees(on: root)
        addJOWDew(on: root)
        addJOWGrass(on: root)
        addJOWButterfly(on: root)
        addJOWStone(on: root)
        addJOWSoil(on: root)
        addJOWCloth(on: root)
        addJOWBase(on: root)
        addJOWShadow(on: root)
        polishSoftShieldHookBarnMossCrestMaterials(on: root)
    }

    private static func addJOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOWStems(on root: SCNNode) {
        if root.childNode(withName: "htJOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOWBees(on root: SCNNode) {
        if root.childNode(withName: "htJOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOWDew(on root: SCNNode) {
        if root.childNode(withName: "htJOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOWStone(on root: SCNNode) {
        if root.childNode(withName: "htJOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOWBase(on root: SCNNode) {
        if root.childNode(withName: "htJOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
