import SceneKit
import UIKit

/// Soft HT SoftWallOWaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWallOWaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQEBlooms(on: root)
        addDQEStems(on: root)
        addDQELeaves(on: root)
        addDQEBees(on: root)
        addDQEDew(on: root)
        addDQEGrass(on: root)
        addDQEButterfly(on: root)
        addDQEStone(on: root)
        addDQESoil(on: root)
        addDQECloth(on: root)
        addDQEBase(on: root)
        addDQEShadow(on: root)
        polishSoftWallOWaterMossCrestMaterials(on: root)
    }

    private static func addDQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWallOWaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQEStems(on root: SCNNode) {
        if root.childNode(withName: "htDQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWallOWaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWallOWaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQEBees(on root: SCNNode) {
        if root.childNode(withName: "htDQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWallOWaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQEDew(on root: SCNNode) {
        if root.childNode(withName: "htDQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWallOWaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWallOWaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWallOWaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQEStone(on root: SCNNode) {
        if root.childNode(withName: "htDQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWallOWaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQESoil(on root: SCNNode) {
        if root.childNode(withName: "htDQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallOWaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQECloth(on root: SCNNode) {
        if root.childNode(withName: "htDQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallOWaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQEBase(on root: SCNNode) {
        if root.childNode(withName: "htDQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallOWaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWallOWaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWallOWaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
