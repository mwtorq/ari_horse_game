import SceneKit
import UIKit

/// Soft HT SoftMudRoomMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudRoomMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTXBlooms(on: root)
        addDTXStems(on: root)
        addDTXLeaves(on: root)
        addDTXBees(on: root)
        addDTXDew(on: root)
        addDTXGrass(on: root)
        addDTXButterfly(on: root)
        addDTXStone(on: root)
        addDTXSoil(on: root)
        addDTXCloth(on: root)
        addDTXBase(on: root)
        addDTXShadow(on: root)
        polishSoftMudRoomMatMossCrestMaterials(on: root)
    }

    private static func addDTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudRoomMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTXStems(on root: SCNNode) {
        if root.childNode(withName: "htDTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudRoomMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudRoomMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTXBees(on root: SCNNode) {
        if root.childNode(withName: "htDTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudRoomMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTXDew(on root: SCNNode) {
        if root.childNode(withName: "htDTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudRoomMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudRoomMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudRoomMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTXStone(on root: SCNNode) {
        if root.childNode(withName: "htDTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudRoomMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMudRoomMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMudRoomMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTXBase(on root: SCNNode) {
        if root.childNode(withName: "htDTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMudRoomMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMudRoomMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudRoomMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
