import SceneKit
import UIKit

/// Soft HT SoftScrollClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJOBlooms(on: root)
        addJJOStems(on: root)
        addJJOLeaves(on: root)
        addJJOBees(on: root)
        addJJODew(on: root)
        addJJOGrass(on: root)
        addJJOButterfly(on: root)
        addJJOStone(on: root)
        addJJOSoil(on: root)
        addJJOCloth(on: root)
        addJJOBase(on: root)
        addJJOShadow(on: root)
        polishSoftScrollClipBarnMossCrestMaterials(on: root)
    }

    private static func addJJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJOStems(on root: SCNNode) {
        if root.childNode(withName: "htJJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJOBees(on root: SCNNode) {
        if root.childNode(withName: "htJJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJODew(on root: SCNNode) {
        if root.childNode(withName: "htJJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJOStone(on root: SCNNode) {
        if root.childNode(withName: "htJJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJOBase(on root: SCNNode) {
        if root.childNode(withName: "htJJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
