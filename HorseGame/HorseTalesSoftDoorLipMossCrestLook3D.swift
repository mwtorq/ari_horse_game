import SceneKit
import UIKit

/// Soft HT SoftDoorLipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorLipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEYBlooms(on: root)
        addDEYStems(on: root)
        addDEYLeaves(on: root)
        addDEYBees(on: root)
        addDEYDew(on: root)
        addDEYGrass(on: root)
        addDEYButterfly(on: root)
        addDEYStone(on: root)
        addDEYSoil(on: root)
        addDEYCloth(on: root)
        addDEYBase(on: root)
        addDEYShadow(on: root)
        polishSoftDoorLipMossCrestMaterials(on: root)
    }

    private static func addDEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorLipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEYStems(on root: SCNNode) {
        if root.childNode(withName: "htDEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorLipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorLipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEYBees(on root: SCNNode) {
        if root.childNode(withName: "htDEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorLipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEYDew(on root: SCNNode) {
        if root.childNode(withName: "htDEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorLipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorLipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorLipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEYStone(on root: SCNNode) {
        if root.childNode(withName: "htDEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorLipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorLipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorLipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEYBase(on root: SCNNode) {
        if root.childNode(withName: "htDEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorLipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorLipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorLipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
