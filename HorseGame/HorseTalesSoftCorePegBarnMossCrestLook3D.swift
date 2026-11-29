import SceneKit
import UIKit

/// Soft HT SoftCorePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXWBlooms(on: root)
        addJXWStems(on: root)
        addJXWLeaves(on: root)
        addJXWBees(on: root)
        addJXWDew(on: root)
        addJXWGrass(on: root)
        addJXWButterfly(on: root)
        addJXWStone(on: root)
        addJXWSoil(on: root)
        addJXWCloth(on: root)
        addJXWBase(on: root)
        addJXWShadow(on: root)
        polishSoftCorePegBarnMossCrestMaterials(on: root)
    }

    private static func addJXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXWStems(on root: SCNNode) {
        if root.childNode(withName: "htJXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXWBees(on root: SCNNode) {
        if root.childNode(withName: "htJXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXWDew(on root: SCNNode) {
        if root.childNode(withName: "htJXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXWStone(on root: SCNNode) {
        if root.childNode(withName: "htJXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXWBase(on root: SCNNode) {
        if root.childNode(withName: "htJXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
