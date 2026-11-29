import SceneKit
import UIKit

/// Soft HT SoftTackRoomRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHQBlooms(on: root)
        addHHQStems(on: root)
        addHHQLeaves(on: root)
        addHHQBees(on: root)
        addHHQDew(on: root)
        addHHQGrass(on: root)
        addHHQButterfly(on: root)
        addHHQStone(on: root)
        addHHQSoil(on: root)
        addHHQCloth(on: root)
        addHHQBase(on: root)
        addHHQShadow(on: root)
        polishSoftTackRoomRackMossCrestMaterials(on: root)
    }

    private static func addHHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHQStems(on root: SCNNode) {
        if root.childNode(withName: "htHHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHQBees(on root: SCNNode) {
        if root.childNode(withName: "htHHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHQDew(on root: SCNNode) {
        if root.childNode(withName: "htHHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHQStone(on root: SCNNode) {
        if root.childNode(withName: "htHHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHQBase(on root: SCNNode) {
        if root.childNode(withName: "htHHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
