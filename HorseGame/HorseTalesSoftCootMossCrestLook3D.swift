import SceneKit
import UIKit

/// Soft HT SoftCootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLaxBlooms(on: root)
        addLaxStems(on: root)
        addLaxLeaves(on: root)
        addLaxBees(on: root)
        addLaxDew(on: root)
        addLaxGrass(on: root)
        addLaxButterfly(on: root)
        addLaxStone(on: root)
        addLaxSoil(on: root)
        addLaxCloth(on: root)
        addLaxBase(on: root)
        addLaxShadow(on: root)
        polishSoftCootMossCrestMaterials(on: root)
    }

    private static func addLaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaxStems(on root: SCNNode) {
        if root.childNode(withName: "htLaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLaxBees(on root: SCNNode) {
        if root.childNode(withName: "htLaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaxDew(on root: SCNNode) {
        if root.childNode(withName: "htLaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaxStone(on root: SCNNode) {
        if root.childNode(withName: "htLaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaxBase(on root: SCNNode) {
        if root.childNode(withName: "htLaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
