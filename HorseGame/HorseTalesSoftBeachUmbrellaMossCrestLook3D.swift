import SceneKit
import UIKit

/// Soft HT SoftBeachUmbrellaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeachUmbrellaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUleBlooms(on: root)
        addUleStems(on: root)
        addUleLeaves(on: root)
        addUleBees(on: root)
        addUleDew(on: root)
        addUleGrass(on: root)
        addUleButterfly(on: root)
        addUleStone(on: root)
        addUleSoil(on: root)
        addUleCloth(on: root)
        addUleBase(on: root)
        addUleShadow(on: root)
        polishSoftBeachUmbrellaMossCrestMaterials(on: root)
    }

    private static func addUleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeachUmbrellaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUleStems(on root: SCNNode) {
        if root.childNode(withName: "htUleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeachUmbrellaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeachUmbrellaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUleBees(on root: SCNNode) {
        if root.childNode(withName: "htUleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeachUmbrellaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUleDew(on root: SCNNode) {
        if root.childNode(withName: "htUleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeachUmbrellaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUleGrass(on root: SCNNode) {
        if root.childNode(withName: "htUleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeachUmbrellaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeachUmbrellaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUleStone(on root: SCNNode) {
        if root.childNode(withName: "htUleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeachUmbrellaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUleSoil(on root: SCNNode) {
        if root.childNode(withName: "htUleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachUmbrellaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUleCloth(on root: SCNNode) {
        if root.childNode(withName: "htUleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachUmbrellaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUleBase(on root: SCNNode) {
        if root.childNode(withName: "htUleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachUmbrellaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUleShadow(on root: SCNNode) {
        if root.childNode(withName: "htUleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUleShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeachUmbrellaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeachUmbrellaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
