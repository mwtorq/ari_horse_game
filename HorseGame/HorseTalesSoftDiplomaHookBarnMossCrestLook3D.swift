import SceneKit
import UIKit

/// Soft HT SoftDiplomaHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNQBlooms(on: root)
        addJNQStems(on: root)
        addJNQLeaves(on: root)
        addJNQBees(on: root)
        addJNQDew(on: root)
        addJNQGrass(on: root)
        addJNQButterfly(on: root)
        addJNQStone(on: root)
        addJNQSoil(on: root)
        addJNQCloth(on: root)
        addJNQBase(on: root)
        addJNQShadow(on: root)
        polishSoftDiplomaHookBarnMossCrestMaterials(on: root)
    }

    private static func addJNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNQStems(on root: SCNNode) {
        if root.childNode(withName: "htJNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNQBees(on root: SCNNode) {
        if root.childNode(withName: "htJNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNQDew(on root: SCNNode) {
        if root.childNode(withName: "htJNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNQStone(on root: SCNNode) {
        if root.childNode(withName: "htJNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNQBase(on root: SCNNode) {
        if root.childNode(withName: "htJNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
