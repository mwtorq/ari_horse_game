import SceneKit
import UIKit

/// Soft HT SoftTackRoomCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIFBlooms(on: root)
        addHIFStems(on: root)
        addHIFLeaves(on: root)
        addHIFBees(on: root)
        addHIFDew(on: root)
        addHIFGrass(on: root)
        addHIFButterfly(on: root)
        addHIFStone(on: root)
        addHIFSoil(on: root)
        addHIFCloth(on: root)
        addHIFBase(on: root)
        addHIFShadow(on: root)
        polishSoftTackRoomCoolerMossCrestMaterials(on: root)
    }

    private static func addHIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIFStems(on root: SCNNode) {
        if root.childNode(withName: "htHIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIFBees(on root: SCNNode) {
        if root.childNode(withName: "htHIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIFDew(on root: SCNNode) {
        if root.childNode(withName: "htHIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIFStone(on root: SCNNode) {
        if root.childNode(withName: "htHIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIFBase(on root: SCNNode) {
        if root.childNode(withName: "htHIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
