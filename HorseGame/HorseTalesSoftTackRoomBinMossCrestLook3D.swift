import SceneKit
import UIKit

/// Soft HT SoftTackRoomBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHRBlooms(on: root)
        addHHRStems(on: root)
        addHHRLeaves(on: root)
        addHHRBees(on: root)
        addHHRDew(on: root)
        addHHRGrass(on: root)
        addHHRButterfly(on: root)
        addHHRStone(on: root)
        addHHRSoil(on: root)
        addHHRCloth(on: root)
        addHHRBase(on: root)
        addHHRShadow(on: root)
        polishSoftTackRoomBinMossCrestMaterials(on: root)
    }

    private static func addHHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHRStems(on root: SCNNode) {
        if root.childNode(withName: "htHHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHRBees(on root: SCNNode) {
        if root.childNode(withName: "htHHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHRDew(on root: SCNNode) {
        if root.childNode(withName: "htHHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHRStone(on root: SCNNode) {
        if root.childNode(withName: "htHHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHRBase(on root: SCNNode) {
        if root.childNode(withName: "htHHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
