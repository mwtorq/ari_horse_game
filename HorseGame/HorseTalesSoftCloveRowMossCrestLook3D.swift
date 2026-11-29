import SceneKit
import UIKit

/// Soft HT SoftCloveRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloveRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGKBlooms(on: root)
        addAGKStems(on: root)
        addAGKLeaves(on: root)
        addAGKBees(on: root)
        addAGKDew(on: root)
        addAGKGrass(on: root)
        addAGKButterfly(on: root)
        addAGKStone(on: root)
        addAGKSoil(on: root)
        addAGKCloth(on: root)
        addAGKBase(on: root)
        addAGKShadow(on: root)
        polishSoftCloveRowMossCrestMaterials(on: root)
    }

    private static func addAGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloveRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGKStems(on root: SCNNode) {
        if root.childNode(withName: "htAGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloveRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloveRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGKBees(on root: SCNNode) {
        if root.childNode(withName: "htAGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloveRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGKDew(on root: SCNNode) {
        if root.childNode(withName: "htAGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloveRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloveRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloveRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGKStone(on root: SCNNode) {
        if root.childNode(withName: "htAGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloveRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCloveRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCloveRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGKBase(on root: SCNNode) {
        if root.childNode(withName: "htAGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCloveRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCloveRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloveRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
