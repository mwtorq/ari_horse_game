import SceneKit
import UIKit

/// Soft HT SoftTackRoomPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHTBlooms(on: root)
        addHHTStems(on: root)
        addHHTLeaves(on: root)
        addHHTBees(on: root)
        addHHTDew(on: root)
        addHHTGrass(on: root)
        addHHTButterfly(on: root)
        addHHTStone(on: root)
        addHHTSoil(on: root)
        addHHTCloth(on: root)
        addHHTBase(on: root)
        addHHTShadow(on: root)
        polishSoftTackRoomPegMossCrestMaterials(on: root)
    }

    private static func addHHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHTStems(on root: SCNNode) {
        if root.childNode(withName: "htHHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHTBees(on root: SCNNode) {
        if root.childNode(withName: "htHHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHTDew(on root: SCNNode) {
        if root.childNode(withName: "htHHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHTStone(on root: SCNNode) {
        if root.childNode(withName: "htHHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHTBase(on root: SCNNode) {
        if root.childNode(withName: "htHHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
