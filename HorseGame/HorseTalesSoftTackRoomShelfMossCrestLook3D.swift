import SceneKit
import UIKit

/// Soft HT SoftTackRoomShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHOBlooms(on: root)
        addHHOStems(on: root)
        addHHOLeaves(on: root)
        addHHOBees(on: root)
        addHHODew(on: root)
        addHHOGrass(on: root)
        addHHOButterfly(on: root)
        addHHOStone(on: root)
        addHHOSoil(on: root)
        addHHOCloth(on: root)
        addHHOBase(on: root)
        addHHOShadow(on: root)
        polishSoftTackRoomShelfMossCrestMaterials(on: root)
    }

    private static func addHHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHOStems(on root: SCNNode) {
        if root.childNode(withName: "htHHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHOBees(on root: SCNNode) {
        if root.childNode(withName: "htHHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHODew(on root: SCNNode) {
        if root.childNode(withName: "htHHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHOStone(on root: SCNNode) {
        if root.childNode(withName: "htHHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHOBase(on root: SCNNode) {
        if root.childNode(withName: "htHHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
