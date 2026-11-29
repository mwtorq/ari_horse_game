import SceneKit
import UIKit

/// Soft HT SoftTackRoomTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIRBlooms(on: root)
        addHIRStems(on: root)
        addHIRLeaves(on: root)
        addHIRBees(on: root)
        addHIRDew(on: root)
        addHIRGrass(on: root)
        addHIRButterfly(on: root)
        addHIRStone(on: root)
        addHIRSoil(on: root)
        addHIRCloth(on: root)
        addHIRBase(on: root)
        addHIRShadow(on: root)
        polishSoftTackRoomTowelMossCrestMaterials(on: root)
    }

    private static func addHIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIRStems(on root: SCNNode) {
        if root.childNode(withName: "htHIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIRBees(on root: SCNNode) {
        if root.childNode(withName: "htHIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIRDew(on root: SCNNode) {
        if root.childNode(withName: "htHIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIRStone(on root: SCNNode) {
        if root.childNode(withName: "htHIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIRBase(on root: SCNNode) {
        if root.childNode(withName: "htHIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTackRoomTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
