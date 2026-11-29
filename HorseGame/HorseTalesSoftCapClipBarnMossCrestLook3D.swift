import SceneKit
import UIKit

/// Soft HT SoftCapClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXCBlooms(on: root)
        addJXCStems(on: root)
        addJXCLeaves(on: root)
        addJXCBees(on: root)
        addJXCDew(on: root)
        addJXCGrass(on: root)
        addJXCButterfly(on: root)
        addJXCStone(on: root)
        addJXCSoil(on: root)
        addJXCCloth(on: root)
        addJXCBase(on: root)
        addJXCShadow(on: root)
        polishSoftCapClipBarnMossCrestMaterials(on: root)
    }

    private static func addJXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXCStems(on root: SCNNode) {
        if root.childNode(withName: "htJXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXCBees(on root: SCNNode) {
        if root.childNode(withName: "htJXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXCDew(on root: SCNNode) {
        if root.childNode(withName: "htJXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXCStone(on root: SCNNode) {
        if root.childNode(withName: "htJXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXCBase(on root: SCNNode) {
        if root.childNode(withName: "htJXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
