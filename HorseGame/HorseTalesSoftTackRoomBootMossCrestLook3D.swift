import SceneKit
import UIKit

/// Soft HT SoftTackRoomBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHZBlooms(on: root)
        addHHZStems(on: root)
        addHHZLeaves(on: root)
        addHHZBees(on: root)
        addHHZDew(on: root)
        addHHZGrass(on: root)
        addHHZButterfly(on: root)
        addHHZStone(on: root)
        addHHZSoil(on: root)
        addHHZCloth(on: root)
        addHHZBase(on: root)
        addHHZShadow(on: root)
        polishSoftTackRoomBootMossCrestMaterials(on: root)
    }

    private static func addHHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHZStems(on root: SCNNode) {
        if root.childNode(withName: "htHHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHZBees(on root: SCNNode) {
        if root.childNode(withName: "htHHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHZDew(on root: SCNNode) {
        if root.childNode(withName: "htHHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHZStone(on root: SCNNode) {
        if root.childNode(withName: "htHHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHZBase(on root: SCNNode) {
        if root.childNode(withName: "htHHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
