import SceneKit
import UIKit

/// Soft HT SoftPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPaxBlooms(on: root)
        addPaxStems(on: root)
        addPaxLeaves(on: root)
        addPaxBees(on: root)
        addPaxDew(on: root)
        addPaxGrass(on: root)
        addPaxButterfly(on: root)
        addPaxStone(on: root)
        addPaxSoil(on: root)
        addPaxCloth(on: root)
        addPaxBase(on: root)
        addPaxShadow(on: root)
        polishSoftPathMossCrestMaterials(on: root)
    }

    private static func addPaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaxStems(on root: SCNNode) {
        if root.childNode(withName: "htPaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPaxBees(on root: SCNNode) {
        if root.childNode(withName: "htPaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaxDew(on root: SCNNode) {
        if root.childNode(withName: "htPaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaxStone(on root: SCNNode) {
        if root.childNode(withName: "htPaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaxBase(on root: SCNNode) {
        if root.childNode(withName: "htPaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
