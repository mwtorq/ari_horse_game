import SceneKit
import UIKit

/// Soft HT SoftStudWelderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudWelderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETIBlooms(on: root)
        addETIStems(on: root)
        addETILeaves(on: root)
        addETIBees(on: root)
        addETIDew(on: root)
        addETIGrass(on: root)
        addETIButterfly(on: root)
        addETIStone(on: root)
        addETISoil(on: root)
        addETICloth(on: root)
        addETIBase(on: root)
        addETIShadow(on: root)
        polishSoftStudWelderMossCrestMaterials(on: root)
    }

    private static func addETIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudWelderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETIStems(on root: SCNNode) {
        if root.childNode(withName: "htETIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudWelderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETILeaves(on root: SCNNode) {
        if root.childNode(withName: "htETILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudWelderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETIBees(on root: SCNNode) {
        if root.childNode(withName: "htETIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudWelderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETIDew(on root: SCNNode) {
        if root.childNode(withName: "htETIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudWelderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETIGrass(on root: SCNNode) {
        if root.childNode(withName: "htETIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudWelderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudWelderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETIStone(on root: SCNNode) {
        if root.childNode(withName: "htETIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudWelderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETISoil(on root: SCNNode) {
        if root.childNode(withName: "htETISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStudWelderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETICloth(on root: SCNNode) {
        if root.childNode(withName: "htETICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStudWelderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETIBase(on root: SCNNode) {
        if root.childNode(withName: "htETIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStudWelderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETIShadow(on root: SCNNode) {
        if root.childNode(withName: "htETIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStudWelderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudWelderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
