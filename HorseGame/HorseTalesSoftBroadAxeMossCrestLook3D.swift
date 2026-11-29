import SceneKit
import UIKit

/// Soft HT SoftBroadAxeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroadAxeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKUBlooms(on: root)
        addDKUStems(on: root)
        addDKULeaves(on: root)
        addDKUBees(on: root)
        addDKUDew(on: root)
        addDKUGrass(on: root)
        addDKUButterfly(on: root)
        addDKUStone(on: root)
        addDKUSoil(on: root)
        addDKUCloth(on: root)
        addDKUBase(on: root)
        addDKUShadow(on: root)
        polishSoftBroadAxeMossCrestMaterials(on: root)
    }

    private static func addDKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroadAxeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKUStems(on root: SCNNode) {
        if root.childNode(withName: "htDKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroadAxeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroadAxeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKUBees(on root: SCNNode) {
        if root.childNode(withName: "htDKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroadAxeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKUDew(on root: SCNNode) {
        if root.childNode(withName: "htDKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroadAxeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroadAxeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroadAxeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKUStone(on root: SCNNode) {
        if root.childNode(withName: "htDKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroadAxeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBroadAxeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBroadAxeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKUBase(on root: SCNNode) {
        if root.childNode(withName: "htDKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBroadAxeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBroadAxeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroadAxeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
