import SceneKit
import UIKit

/// Soft HT SoftBandageRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandageRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAQBlooms(on: root)
        addBAQStems(on: root)
        addBAQLeaves(on: root)
        addBAQBees(on: root)
        addBAQDew(on: root)
        addBAQGrass(on: root)
        addBAQButterfly(on: root)
        addBAQStone(on: root)
        addBAQSoil(on: root)
        addBAQCloth(on: root)
        addBAQBase(on: root)
        addBAQShadow(on: root)
        polishSoftBandageRoomMossCrestMaterials(on: root)
    }

    private static func addBAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandageRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAQStems(on root: SCNNode) {
        if root.childNode(withName: "htBAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandageRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandageRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAQBees(on root: SCNNode) {
        if root.childNode(withName: "htBAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandageRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAQDew(on root: SCNNode) {
        if root.childNode(withName: "htBAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandageRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandageRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandageRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAQStone(on root: SCNNode) {
        if root.childNode(withName: "htBAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandageRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandageRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandageRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAQBase(on root: SCNNode) {
        if root.childNode(withName: "htBAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandageRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandageRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandageRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
