import SceneKit
import UIKit

/// Soft HT SoftTackRoomBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIEBlooms(on: root)
        addHIEStems(on: root)
        addHIELeaves(on: root)
        addHIEBees(on: root)
        addHIEDew(on: root)
        addHIEGrass(on: root)
        addHIEButterfly(on: root)
        addHIEStone(on: root)
        addHIESoil(on: root)
        addHIECloth(on: root)
        addHIEBase(on: root)
        addHIEShadow(on: root)
        polishSoftTackRoomBlanketMossCrestMaterials(on: root)
    }

    private static func addHIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIEStems(on root: SCNNode) {
        if root.childNode(withName: "htHIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIEBees(on root: SCNNode) {
        if root.childNode(withName: "htHIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIEDew(on root: SCNNode) {
        if root.childNode(withName: "htHIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIEStone(on root: SCNNode) {
        if root.childNode(withName: "htHIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIESoil(on root: SCNNode) {
        if root.childNode(withName: "htHIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIECloth(on root: SCNNode) {
        if root.childNode(withName: "htHIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIEBase(on root: SCNNode) {
        if root.childNode(withName: "htHIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
