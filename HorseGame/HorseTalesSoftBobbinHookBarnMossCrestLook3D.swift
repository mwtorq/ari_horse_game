import SceneKit
import UIKit

/// Soft HT SoftBobbinHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDQBlooms(on: root)
        addKDQStems(on: root)
        addKDQLeaves(on: root)
        addKDQBees(on: root)
        addKDQDew(on: root)
        addKDQGrass(on: root)
        addKDQButterfly(on: root)
        addKDQStone(on: root)
        addKDQSoil(on: root)
        addKDQCloth(on: root)
        addKDQBase(on: root)
        addKDQShadow(on: root)
        polishSoftBobbinHookBarnMossCrestMaterials(on: root)
    }

    private static func addKDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDQStems(on root: SCNNode) {
        if root.childNode(withName: "htKDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDQBees(on root: SCNNode) {
        if root.childNode(withName: "htKDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDQDew(on root: SCNNode) {
        if root.childNode(withName: "htKDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDQStone(on root: SCNNode) {
        if root.childNode(withName: "htKDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDQBase(on root: SCNNode) {
        if root.childNode(withName: "htKDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBobbinHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
