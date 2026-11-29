import SceneKit
import UIKit

/// Soft HT SoftTackRoomLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHVBlooms(on: root)
        addHHVStems(on: root)
        addHHVLeaves(on: root)
        addHHVBees(on: root)
        addHHVDew(on: root)
        addHHVGrass(on: root)
        addHHVButterfly(on: root)
        addHHVStone(on: root)
        addHHVSoil(on: root)
        addHHVCloth(on: root)
        addHHVBase(on: root)
        addHHVShadow(on: root)
        polishSoftTackRoomLampMossCrestMaterials(on: root)
    }

    private static func addHHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHVStems(on root: SCNNode) {
        if root.childNode(withName: "htHHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHVBees(on root: SCNNode) {
        if root.childNode(withName: "htHHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHVDew(on root: SCNNode) {
        if root.childNode(withName: "htHHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHVStone(on root: SCNNode) {
        if root.childNode(withName: "htHHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHVBase(on root: SCNNode) {
        if root.childNode(withName: "htHHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
