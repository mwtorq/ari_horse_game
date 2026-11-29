import SceneKit
import UIKit

/// Soft HT SoftKneePadRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKneePadRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNRBlooms(on: root)
        addGNRStems(on: root)
        addGNRLeaves(on: root)
        addGNRBees(on: root)
        addGNRDew(on: root)
        addGNRGrass(on: root)
        addGNRButterfly(on: root)
        addGNRStone(on: root)
        addGNRSoil(on: root)
        addGNRCloth(on: root)
        addGNRBase(on: root)
        addGNRShadow(on: root)
        polishSoftKneePadRaceMossCrestMaterials(on: root)
    }

    private static func addGNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softKneePadRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNRStems(on root: SCNNode) {
        if root.childNode(withName: "htGNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softKneePadRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softKneePadRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNRBees(on root: SCNNode) {
        if root.childNode(withName: "htGNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softKneePadRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNRDew(on root: SCNNode) {
        if root.childNode(withName: "htGNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softKneePadRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softKneePadRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softKneePadRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNRStone(on root: SCNNode) {
        if root.childNode(withName: "htGNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softKneePadRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneePadRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneePadRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNRBase(on root: SCNNode) {
        if root.childNode(withName: "htGNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneePadRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneePadRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKneePadRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
