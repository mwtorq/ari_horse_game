import SceneKit
import UIKit

/// Soft HT SoftTackRoomSpurMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomSpurMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIDBlooms(on: root)
        addHIDStems(on: root)
        addHIDLeaves(on: root)
        addHIDBees(on: root)
        addHIDDew(on: root)
        addHIDGrass(on: root)
        addHIDButterfly(on: root)
        addHIDStone(on: root)
        addHIDSoil(on: root)
        addHIDCloth(on: root)
        addHIDBase(on: root)
        addHIDShadow(on: root)
        polishSoftTackRoomSpurMossCrestMaterials(on: root)
    }

    private static func addHIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomSpurMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIDStems(on root: SCNNode) {
        if root.childNode(withName: "htHIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomSpurMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomSpurMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIDBees(on root: SCNNode) {
        if root.childNode(withName: "htHIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomSpurMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIDDew(on root: SCNNode) {
        if root.childNode(withName: "htHIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomSpurMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomSpurMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomSpurMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIDStone(on root: SCNNode) {
        if root.childNode(withName: "htHIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomSpurMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomSpurMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomSpurMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIDBase(on root: SCNNode) {
        if root.childNode(withName: "htHIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomSpurMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackRoomSpurMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomSpurMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
