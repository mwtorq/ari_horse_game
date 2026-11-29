import SceneKit
import UIKit

/// Soft HT SoftDragonflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDragonflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbpBlooms(on: root)
        addIbpStems(on: root)
        addIbpLeaves(on: root)
        addIbpBees(on: root)
        addIbpDew(on: root)
        addIbpGrass(on: root)
        addIbpButterfly(on: root)
        addIbpStone(on: root)
        addIbpSoil(on: root)
        addIbpCloth(on: root)
        addIbpBase(on: root)
        addIbpShadow(on: root)
        polishSoftDragonflyMossCrestMaterials(on: root)
    }

    private static func addIbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDragonflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbpStems(on root: SCNNode) {
        if root.childNode(withName: "htIbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDragonflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDragonflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbpBees(on root: SCNNode) {
        if root.childNode(withName: "htIbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDragonflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbpDew(on root: SCNNode) {
        if root.childNode(withName: "htIbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDragonflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDragonflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDragonflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbpStone(on root: SCNNode) {
        if root.childNode(withName: "htIbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDragonflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDragonflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDragonflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbpBase(on root: SCNNode) {
        if root.childNode(withName: "htIbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDragonflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDragonflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDragonflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
