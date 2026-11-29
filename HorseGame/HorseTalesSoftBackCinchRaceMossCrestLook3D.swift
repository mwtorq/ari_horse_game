import SceneKit
import UIKit

/// Soft HT SoftBackCinchRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackCinchRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMPBlooms(on: root)
        addGMPStems(on: root)
        addGMPLeaves(on: root)
        addGMPBees(on: root)
        addGMPDew(on: root)
        addGMPGrass(on: root)
        addGMPButterfly(on: root)
        addGMPStone(on: root)
        addGMPSoil(on: root)
        addGMPCloth(on: root)
        addGMPBase(on: root)
        addGMPShadow(on: root)
        polishSoftBackCinchRaceMossCrestMaterials(on: root)
    }

    private static func addGMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackCinchRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMPStems(on root: SCNNode) {
        if root.childNode(withName: "htGMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackCinchRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackCinchRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMPBees(on root: SCNNode) {
        if root.childNode(withName: "htGMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackCinchRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMPDew(on root: SCNNode) {
        if root.childNode(withName: "htGMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackCinchRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackCinchRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackCinchRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMPStone(on root: SCNNode) {
        if root.childNode(withName: "htGMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackCinchRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackCinchRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackCinchRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMPBase(on root: SCNNode) {
        if root.childNode(withName: "htGMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackCinchRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBackCinchRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackCinchRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
