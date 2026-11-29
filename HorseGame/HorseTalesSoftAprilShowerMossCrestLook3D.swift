import SceneKit
import UIKit

/// Soft HT SoftAprilShowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAprilShowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTbiBlooms(on: root)
        addTbiStems(on: root)
        addTbiLeaves(on: root)
        addTbiBees(on: root)
        addTbiDew(on: root)
        addTbiGrass(on: root)
        addTbiButterfly(on: root)
        addTbiStone(on: root)
        addTbiSoil(on: root)
        addTbiCloth(on: root)
        addTbiBase(on: root)
        addTbiShadow(on: root)
        polishSoftAprilShowerMossCrestMaterials(on: root)
    }

    private static func addTbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAprilShowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbiStems(on root: SCNNode) {
        if root.childNode(withName: "htTbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAprilShowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAprilShowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTbiBees(on root: SCNNode) {
        if root.childNode(withName: "htTbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAprilShowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbiDew(on root: SCNNode) {
        if root.childNode(withName: "htTbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAprilShowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAprilShowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAprilShowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbiStone(on root: SCNNode) {
        if root.childNode(withName: "htTbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAprilShowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAprilShowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAprilShowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbiBase(on root: SCNNode) {
        if root.childNode(withName: "htTbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAprilShowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAprilShowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAprilShowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
