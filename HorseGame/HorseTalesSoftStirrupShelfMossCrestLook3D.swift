import SceneKit
import UIKit

/// Soft HT SoftStirrupShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXBBlooms(on: root)
        addHXBStems(on: root)
        addHXBLeaves(on: root)
        addHXBBees(on: root)
        addHXBDew(on: root)
        addHXBGrass(on: root)
        addHXBButterfly(on: root)
        addHXBStone(on: root)
        addHXBSoil(on: root)
        addHXBCloth(on: root)
        addHXBBase(on: root)
        addHXBShadow(on: root)
        polishSoftStirrupShelfMossCrestMaterials(on: root)
    }

    private static func addHXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXBStems(on root: SCNNode) {
        if root.childNode(withName: "htHXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXBBees(on root: SCNNode) {
        if root.childNode(withName: "htHXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXBDew(on root: SCNNode) {
        if root.childNode(withName: "htHXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXBStone(on root: SCNNode) {
        if root.childNode(withName: "htHXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXBBase(on root: SCNNode) {
        if root.childNode(withName: "htHXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
