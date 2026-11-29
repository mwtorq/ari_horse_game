import SceneKit
import UIKit

/// Soft HT SoftTackRoomPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHINBlooms(on: root)
        addHINStems(on: root)
        addHINLeaves(on: root)
        addHINBees(on: root)
        addHINDew(on: root)
        addHINGrass(on: root)
        addHINButterfly(on: root)
        addHINStone(on: root)
        addHINSoil(on: root)
        addHINCloth(on: root)
        addHINBase(on: root)
        addHINShadow(on: root)
        polishSoftTackRoomPickMossCrestMaterials(on: root)
    }

    private static func addHINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHINStems(on root: SCNNode) {
        if root.childNode(withName: "htHINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHINBees(on root: SCNNode) {
        if root.childNode(withName: "htHINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHINDew(on root: SCNNode) {
        if root.childNode(withName: "htHINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHINGrass(on root: SCNNode) {
        if root.childNode(withName: "htHINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHINStone(on root: SCNNode) {
        if root.childNode(withName: "htHINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHINSoil(on root: SCNNode) {
        if root.childNode(withName: "htHINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHINCloth(on root: SCNNode) {
        if root.childNode(withName: "htHINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHINBase(on root: SCNNode) {
        if root.childNode(withName: "htHINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHINShadow(on root: SCNNode) {
        if root.childNode(withName: "htHINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHINShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
