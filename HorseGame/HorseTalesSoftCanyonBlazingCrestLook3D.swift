import SceneKit
import UIKit

/// Soft HT SoftCanyonBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanyonBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCynBlooms(on: root)
        addCynStems(on: root)
        addCynLeaves(on: root)
        addCynBees(on: root)
        addCynDew(on: root)
        addCynGrass(on: root)
        addCynButterfly(on: root)
        addCynStone(on: root)
        addCynSoil(on: root)
        addCynCloth(on: root)
        addCynBase(on: root)
        addCynShadow(on: root)
        polishSoftCanyonBlazingCrestMaterials(on: root)
    }

    private static func addCynBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCynBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanyonBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCynStems(on root: SCNNode) {
        if root.childNode(withName: "htCynStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanyonBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCynLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCynLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanyonBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCynBees(on root: SCNNode) {
        if root.childNode(withName: "htCynBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanyonBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCynDew(on root: SCNNode) {
        if root.childNode(withName: "htCynDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanyonBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCynGrass(on root: SCNNode) {
        if root.childNode(withName: "htCynGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanyonBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCynButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCynButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanyonBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCynStone(on root: SCNNode) {
        if root.childNode(withName: "htCynStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanyonBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCynSoil(on root: SCNNode) {
        if root.childNode(withName: "htCynSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCynCloth(on root: SCNNode) {
        if root.childNode(withName: "htCynCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCynBase(on root: SCNNode) {
        if root.childNode(withName: "htCynBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCynShadow(on root: SCNNode) {
        if root.childNode(withName: "htCynShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCynShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanyonBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanyonBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
