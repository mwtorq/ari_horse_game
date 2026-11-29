import SceneKit
import UIKit

/// Soft HT SoftSkullCapRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullCapRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNLBlooms(on: root)
        addGNLStems(on: root)
        addGNLLeaves(on: root)
        addGNLBees(on: root)
        addGNLDew(on: root)
        addGNLGrass(on: root)
        addGNLButterfly(on: root)
        addGNLStone(on: root)
        addGNLSoil(on: root)
        addGNLCloth(on: root)
        addGNLBase(on: root)
        addGNLShadow(on: root)
        polishSoftSkullCapRaceMossCrestMaterials(on: root)
    }

    private static func addGNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullCapRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNLStems(on root: SCNNode) {
        if root.childNode(withName: "htGNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullCapRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullCapRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNLBees(on root: SCNNode) {
        if root.childNode(withName: "htGNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullCapRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNLDew(on root: SCNNode) {
        if root.childNode(withName: "htGNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullCapRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullCapRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullCapRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNLStone(on root: SCNNode) {
        if root.childNode(withName: "htGNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullCapRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullCapRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullCapRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNLBase(on root: SCNNode) {
        if root.childNode(withName: "htGNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullCapRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullCapRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullCapRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
