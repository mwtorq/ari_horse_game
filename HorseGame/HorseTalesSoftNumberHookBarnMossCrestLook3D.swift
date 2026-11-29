import SceneKit
import UIKit

/// Soft HT SoftNumberHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMLBlooms(on: root)
        addIMLStems(on: root)
        addIMLLeaves(on: root)
        addIMLBees(on: root)
        addIMLDew(on: root)
        addIMLGrass(on: root)
        addIMLButterfly(on: root)
        addIMLStone(on: root)
        addIMLSoil(on: root)
        addIMLCloth(on: root)
        addIMLBase(on: root)
        addIMLShadow(on: root)
        polishSoftNumberHookBarnMossCrestMaterials(on: root)
    }

    private static func addIMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMLStems(on root: SCNNode) {
        if root.childNode(withName: "htIMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMLBees(on root: SCNNode) {
        if root.childNode(withName: "htIMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMLDew(on root: SCNNode) {
        if root.childNode(withName: "htIMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMLStone(on root: SCNNode) {
        if root.childNode(withName: "htIMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMLBase(on root: SCNNode) {
        if root.childNode(withName: "htIMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
