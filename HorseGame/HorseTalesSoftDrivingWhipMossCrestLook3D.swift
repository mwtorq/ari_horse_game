import SceneKit
import UIKit

/// Soft HT SoftDrivingWhipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrivingWhipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQdwBlooms(on: root)
        addQdwStems(on: root)
        addQdwLeaves(on: root)
        addQdwBees(on: root)
        addQdwDew(on: root)
        addQdwGrass(on: root)
        addQdwButterfly(on: root)
        addQdwStone(on: root)
        addQdwSoil(on: root)
        addQdwCloth(on: root)
        addQdwBase(on: root)
        addQdwShadow(on: root)
        polishSoftDrivingWhipMossCrestMaterials(on: root)
    }

    private static func addQdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrivingWhipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQdwStems(on root: SCNNode) {
        if root.childNode(withName: "htQdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrivingWhipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrivingWhipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQdwBees(on root: SCNNode) {
        if root.childNode(withName: "htQdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrivingWhipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQdwDew(on root: SCNNode) {
        if root.childNode(withName: "htQdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrivingWhipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrivingWhipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrivingWhipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQdwStone(on root: SCNNode) {
        if root.childNode(withName: "htQdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrivingWhipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDrivingWhipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDrivingWhipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQdwBase(on root: SCNNode) {
        if root.childNode(withName: "htQdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDrivingWhipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQdwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDrivingWhipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrivingWhipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
