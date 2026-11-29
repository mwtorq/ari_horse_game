import SceneKit
import UIKit

/// Soft HT SoftCaliperDialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaliperDialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZBBlooms(on: root)
        addCZBStems(on: root)
        addCZBLeaves(on: root)
        addCZBBees(on: root)
        addCZBDew(on: root)
        addCZBGrass(on: root)
        addCZBButterfly(on: root)
        addCZBStone(on: root)
        addCZBSoil(on: root)
        addCZBCloth(on: root)
        addCZBBase(on: root)
        addCZBShadow(on: root)
        polishSoftCaliperDialMossCrestMaterials(on: root)
    }

    private static func addCZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaliperDialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZBStems(on root: SCNNode) {
        if root.childNode(withName: "htCZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaliperDialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaliperDialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZBBees(on root: SCNNode) {
        if root.childNode(withName: "htCZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaliperDialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZBDew(on root: SCNNode) {
        if root.childNode(withName: "htCZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaliperDialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaliperDialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaliperDialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZBStone(on root: SCNNode) {
        if root.childNode(withName: "htCZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaliperDialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperDialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperDialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZBBase(on root: SCNNode) {
        if root.childNode(withName: "htCZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperDialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperDialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaliperDialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
