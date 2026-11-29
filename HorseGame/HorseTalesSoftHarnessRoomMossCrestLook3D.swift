import SceneKit
import UIKit

/// Soft HT SoftHarnessRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarnessRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARQBlooms(on: root)
        addARQStems(on: root)
        addARQLeaves(on: root)
        addARQBees(on: root)
        addARQDew(on: root)
        addARQGrass(on: root)
        addARQButterfly(on: root)
        addARQStone(on: root)
        addARQSoil(on: root)
        addARQCloth(on: root)
        addARQBase(on: root)
        addARQShadow(on: root)
        polishSoftHarnessRoomMossCrestMaterials(on: root)
    }

    private static func addARQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarnessRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARQStems(on root: SCNNode) {
        if root.childNode(withName: "htARQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarnessRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarnessRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARQBees(on root: SCNNode) {
        if root.childNode(withName: "htARQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarnessRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARQDew(on root: SCNNode) {
        if root.childNode(withName: "htARQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarnessRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARQGrass(on root: SCNNode) {
        if root.childNode(withName: "htARQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarnessRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarnessRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARQStone(on root: SCNNode) {
        if root.childNode(withName: "htARQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarnessRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARQSoil(on root: SCNNode) {
        if root.childNode(withName: "htARQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARQCloth(on root: SCNNode) {
        if root.childNode(withName: "htARQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARQBase(on root: SCNNode) {
        if root.childNode(withName: "htARQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARQShadow(on root: SCNNode) {
        if root.childNode(withName: "htARQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarnessRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
