import SceneKit
import UIKit

/// Soft HT SoftIcefieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcefieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHswBlooms(on: root)
        addHswStems(on: root)
        addHswLeaves(on: root)
        addHswBees(on: root)
        addHswDew(on: root)
        addHswGrass(on: root)
        addHswButterfly(on: root)
        addHswStone(on: root)
        addHswSoil(on: root)
        addHswCloth(on: root)
        addHswBase(on: root)
        addHswShadow(on: root)
        polishSoftIcefieldMossCrestMaterials(on: root)
    }

    private static func addHswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcefieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHswStems(on root: SCNNode) {
        if root.childNode(withName: "htHswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcefieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcefieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHswBees(on root: SCNNode) {
        if root.childNode(withName: "htHswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcefieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHswDew(on root: SCNNode) {
        if root.childNode(withName: "htHswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcefieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHswGrass(on root: SCNNode) {
        if root.childNode(withName: "htHswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcefieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcefieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHswStone(on root: SCNNode) {
        if root.childNode(withName: "htHswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcefieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHswSoil(on root: SCNNode) {
        if root.childNode(withName: "htHswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcefieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHswCloth(on root: SCNNode) {
        if root.childNode(withName: "htHswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcefieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHswBase(on root: SCNNode) {
        if root.childNode(withName: "htHswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcefieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHswShadow(on root: SCNNode) {
        if root.childNode(withName: "htHswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHswShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softIcefieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcefieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
