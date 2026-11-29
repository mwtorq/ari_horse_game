import SceneKit
import UIKit

/// Soft HT SoftTackRoomPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHYBlooms(on: root)
        addHHYStems(on: root)
        addHHYLeaves(on: root)
        addHHYBees(on: root)
        addHHYDew(on: root)
        addHHYGrass(on: root)
        addHHYButterfly(on: root)
        addHHYStone(on: root)
        addHHYSoil(on: root)
        addHHYCloth(on: root)
        addHHYBase(on: root)
        addHHYShadow(on: root)
        polishSoftTackRoomPadMossCrestMaterials(on: root)
    }

    private static func addHHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHYStems(on root: SCNNode) {
        if root.childNode(withName: "htHHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHYBees(on root: SCNNode) {
        if root.childNode(withName: "htHHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHYDew(on root: SCNNode) {
        if root.childNode(withName: "htHHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHYStone(on root: SCNNode) {
        if root.childNode(withName: "htHHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHYBase(on root: SCNNode) {
        if root.childNode(withName: "htHHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
