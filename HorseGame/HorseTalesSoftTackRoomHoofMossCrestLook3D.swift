import SceneKit
import UIKit

/// Soft HT SoftTackRoomHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIMBlooms(on: root)
        addHIMStems(on: root)
        addHIMLeaves(on: root)
        addHIMBees(on: root)
        addHIMDew(on: root)
        addHIMGrass(on: root)
        addHIMButterfly(on: root)
        addHIMStone(on: root)
        addHIMSoil(on: root)
        addHIMCloth(on: root)
        addHIMBase(on: root)
        addHIMShadow(on: root)
        polishSoftTackRoomHoofMossCrestMaterials(on: root)
    }

    private static func addHIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIMStems(on root: SCNNode) {
        if root.childNode(withName: "htHIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIMBees(on root: SCNNode) {
        if root.childNode(withName: "htHIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIMDew(on root: SCNNode) {
        if root.childNode(withName: "htHIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIMStone(on root: SCNNode) {
        if root.childNode(withName: "htHIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIMBase(on root: SCNNode) {
        if root.childNode(withName: "htHIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackRoomHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
