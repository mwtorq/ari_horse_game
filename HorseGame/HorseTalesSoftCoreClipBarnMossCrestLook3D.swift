import SceneKit
import UIKit

/// Soft HT SoftCoreClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYIBlooms(on: root)
        addJYIStems(on: root)
        addJYILeaves(on: root)
        addJYIBees(on: root)
        addJYIDew(on: root)
        addJYIGrass(on: root)
        addJYIButterfly(on: root)
        addJYIStone(on: root)
        addJYISoil(on: root)
        addJYICloth(on: root)
        addJYIBase(on: root)
        addJYIShadow(on: root)
        polishSoftCoreClipBarnMossCrestMaterials(on: root)
    }

    private static func addJYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYIStems(on root: SCNNode) {
        if root.childNode(withName: "htJYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYIBees(on root: SCNNode) {
        if root.childNode(withName: "htJYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYIDew(on root: SCNNode) {
        if root.childNode(withName: "htJYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYIStone(on root: SCNNode) {
        if root.childNode(withName: "htJYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYISoil(on root: SCNNode) {
        if root.childNode(withName: "htJYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYICloth(on root: SCNNode) {
        if root.childNode(withName: "htJYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYIBase(on root: SCNNode) {
        if root.childNode(withName: "htJYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
