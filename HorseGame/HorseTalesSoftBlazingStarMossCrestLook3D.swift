import SceneKit
import UIKit

/// Soft HT SoftBlazingStarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingStarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVhwBlooms(on: root)
        addVhwStems(on: root)
        addVhwLeaves(on: root)
        addVhwBees(on: root)
        addVhwDew(on: root)
        addVhwGrass(on: root)
        addVhwButterfly(on: root)
        addVhwStone(on: root)
        addVhwSoil(on: root)
        addVhwCloth(on: root)
        addVhwBase(on: root)
        addVhwShadow(on: root)
        polishSoftBlazingStarMossCrestMaterials(on: root)
    }

    private static func addVhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingStarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhwStems(on root: SCNNode) {
        if root.childNode(withName: "htVhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingStarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingStarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVhwBees(on root: SCNNode) {
        if root.childNode(withName: "htVhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingStarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhwDew(on root: SCNNode) {
        if root.childNode(withName: "htVhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingStarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingStarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingStarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhwStone(on root: SCNNode) {
        if root.childNode(withName: "htVhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingStarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlazingStarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlazingStarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhwBase(on root: SCNNode) {
        if root.childNode(withName: "htVhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlazingStarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlazingStarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingStarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
