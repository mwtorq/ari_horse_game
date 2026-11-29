import SceneKit
import UIKit

/// Soft HT SoftRollHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSOBlooms(on: root)
        addJSOStems(on: root)
        addJSOLeaves(on: root)
        addJSOBees(on: root)
        addJSODew(on: root)
        addJSOGrass(on: root)
        addJSOButterfly(on: root)
        addJSOStone(on: root)
        addJSOSoil(on: root)
        addJSOCloth(on: root)
        addJSOBase(on: root)
        addJSOShadow(on: root)
        polishSoftRollHookBarnMossCrestMaterials(on: root)
    }

    private static func addJSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSOStems(on root: SCNNode) {
        if root.childNode(withName: "htJSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSOBees(on root: SCNNode) {
        if root.childNode(withName: "htJSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSODew(on root: SCNNode) {
        if root.childNode(withName: "htJSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSOStone(on root: SCNNode) {
        if root.childNode(withName: "htJSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSOBase(on root: SCNNode) {
        if root.childNode(withName: "htJSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
