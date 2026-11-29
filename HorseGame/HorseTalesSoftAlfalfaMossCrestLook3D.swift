import SceneKit
import UIKit

/// Soft HT SoftAlfalfaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlfalfaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYkxBlooms(on: root)
        addYkxStems(on: root)
        addYkxLeaves(on: root)
        addYkxBees(on: root)
        addYkxDew(on: root)
        addYkxGrass(on: root)
        addYkxButterfly(on: root)
        addYkxStone(on: root)
        addYkxSoil(on: root)
        addYkxCloth(on: root)
        addYkxBase(on: root)
        addYkxShadow(on: root)
        polishSoftAlfalfaMossCrestMaterials(on: root)
    }

    private static func addYkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlfalfaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkxStems(on root: SCNNode) {
        if root.childNode(withName: "htYkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlfalfaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlfalfaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYkxBees(on root: SCNNode) {
        if root.childNode(withName: "htYkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlfalfaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkxDew(on root: SCNNode) {
        if root.childNode(withName: "htYkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlfalfaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htYkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlfalfaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlfalfaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkxStone(on root: SCNNode) {
        if root.childNode(withName: "htYkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlfalfaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htYkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlfalfaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htYkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlfalfaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkxBase(on root: SCNNode) {
        if root.childNode(withName: "htYkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlfalfaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htYkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlfalfaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlfalfaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
