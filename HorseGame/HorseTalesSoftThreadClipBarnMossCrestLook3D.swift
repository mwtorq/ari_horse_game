import SceneKit
import UIKit

/// Soft HT SoftThreadClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZOBlooms(on: root)
        addJZOStems(on: root)
        addJZOLeaves(on: root)
        addJZOBees(on: root)
        addJZODew(on: root)
        addJZOGrass(on: root)
        addJZOButterfly(on: root)
        addJZOStone(on: root)
        addJZOSoil(on: root)
        addJZOCloth(on: root)
        addJZOBase(on: root)
        addJZOShadow(on: root)
        polishSoftThreadClipBarnMossCrestMaterials(on: root)
    }

    private static func addJZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZOStems(on root: SCNNode) {
        if root.childNode(withName: "htJZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZOBees(on root: SCNNode) {
        if root.childNode(withName: "htJZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZODew(on root: SCNNode) {
        if root.childNode(withName: "htJZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZOStone(on root: SCNNode) {
        if root.childNode(withName: "htJZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZOBase(on root: SCNNode) {
        if root.childNode(withName: "htJZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
