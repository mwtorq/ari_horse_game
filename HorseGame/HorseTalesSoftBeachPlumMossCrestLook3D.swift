import SceneKit
import UIKit

/// Soft HT SoftBeachPlumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeachPlumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMleBlooms(on: root)
        addMleStems(on: root)
        addMleLeaves(on: root)
        addMleBees(on: root)
        addMleDew(on: root)
        addMleGrass(on: root)
        addMleButterfly(on: root)
        addMleStone(on: root)
        addMleSoil(on: root)
        addMleCloth(on: root)
        addMleBase(on: root)
        addMleShadow(on: root)
        polishSoftBeachPlumMossCrestMaterials(on: root)
    }

    private static func addMleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeachPlumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMleStems(on root: SCNNode) {
        if root.childNode(withName: "htMleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeachPlumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeachPlumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMleBees(on root: SCNNode) {
        if root.childNode(withName: "htMleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeachPlumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMleDew(on root: SCNNode) {
        if root.childNode(withName: "htMleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeachPlumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMleGrass(on root: SCNNode) {
        if root.childNode(withName: "htMleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeachPlumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeachPlumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMleStone(on root: SCNNode) {
        if root.childNode(withName: "htMleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeachPlumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMleSoil(on root: SCNNode) {
        if root.childNode(withName: "htMleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachPlumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMleCloth(on root: SCNNode) {
        if root.childNode(withName: "htMleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachPlumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMleBase(on root: SCNNode) {
        if root.childNode(withName: "htMleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachPlumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMleShadow(on root: SCNNode) {
        if root.childNode(withName: "htMleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMleShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachPlumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeachPlumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
