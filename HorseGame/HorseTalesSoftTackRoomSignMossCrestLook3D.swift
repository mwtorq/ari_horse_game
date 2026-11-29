import SceneKit
import UIKit

/// Soft HT SoftTackRoomSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHISBlooms(on: root)
        addHISStems(on: root)
        addHISLeaves(on: root)
        addHISBees(on: root)
        addHISDew(on: root)
        addHISGrass(on: root)
        addHISButterfly(on: root)
        addHISStone(on: root)
        addHISSoil(on: root)
        addHISCloth(on: root)
        addHISBase(on: root)
        addHISShadow(on: root)
        polishSoftTackRoomSignMossCrestMaterials(on: root)
    }

    private static func addHISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHISStems(on root: SCNNode) {
        if root.childNode(withName: "htHISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHISBees(on root: SCNNode) {
        if root.childNode(withName: "htHISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHISDew(on root: SCNNode) {
        if root.childNode(withName: "htHISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHISGrass(on root: SCNNode) {
        if root.childNode(withName: "htHISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHISStone(on root: SCNNode) {
        if root.childNode(withName: "htHISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHISSoil(on root: SCNNode) {
        if root.childNode(withName: "htHISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHISCloth(on root: SCNNode) {
        if root.childNode(withName: "htHISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHISBase(on root: SCNNode) {
        if root.childNode(withName: "htHISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHISShadow(on root: SCNNode) {
        if root.childNode(withName: "htHISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHISShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackRoomSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
