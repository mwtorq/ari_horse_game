import SceneKit
import UIKit

/// Soft HT SoftNestCamMountMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNestCamMountMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSTBlooms(on: root)
        addDSTStems(on: root)
        addDSTLeaves(on: root)
        addDSTBees(on: root)
        addDSTDew(on: root)
        addDSTGrass(on: root)
        addDSTButterfly(on: root)
        addDSTStone(on: root)
        addDSTSoil(on: root)
        addDSTCloth(on: root)
        addDSTBase(on: root)
        addDSTShadow(on: root)
        polishSoftNestCamMountMossCrestMaterials(on: root)
    }

    private static func addDSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNestCamMountMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSTStems(on root: SCNNode) {
        if root.childNode(withName: "htDSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNestCamMountMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNestCamMountMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSTBees(on root: SCNNode) {
        if root.childNode(withName: "htDSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNestCamMountMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSTDew(on root: SCNNode) {
        if root.childNode(withName: "htDSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNestCamMountMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNestCamMountMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNestCamMountMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSTStone(on root: SCNNode) {
        if root.childNode(withName: "htDSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNestCamMountMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestCamMountMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestCamMountMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSTBase(on root: SCNNode) {
        if root.childNode(withName: "htDSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestCamMountMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNestCamMountMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNestCamMountMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
