import SceneKit
import UIKit

/// Soft HT SoftArrowClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArrowClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJOBlooms(on: root)
        addEJOStems(on: root)
        addEJOLeaves(on: root)
        addEJOBees(on: root)
        addEJODew(on: root)
        addEJOGrass(on: root)
        addEJOButterfly(on: root)
        addEJOStone(on: root)
        addEJOSoil(on: root)
        addEJOCloth(on: root)
        addEJOBase(on: root)
        addEJOShadow(on: root)
        polishSoftArrowClampMossCrestMaterials(on: root)
    }

    private static func addEJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softArrowClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJOStems(on root: SCNNode) {
        if root.childNode(withName: "htEJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softArrowClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softArrowClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJOBees(on root: SCNNode) {
        if root.childNode(withName: "htEJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softArrowClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJODew(on root: SCNNode) {
        if root.childNode(withName: "htEJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softArrowClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softArrowClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softArrowClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJOStone(on root: SCNNode) {
        if root.childNode(withName: "htEJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softArrowClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArrowClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArrowClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJOBase(on root: SCNNode) {
        if root.childNode(withName: "htEJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArrowClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArrowClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArrowClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
