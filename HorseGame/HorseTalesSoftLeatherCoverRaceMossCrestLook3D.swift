import SceneKit
import UIKit

/// Soft HT SoftLeatherCoverRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherCoverRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNCBlooms(on: root)
        addGNCStems(on: root)
        addGNCLeaves(on: root)
        addGNCBees(on: root)
        addGNCDew(on: root)
        addGNCGrass(on: root)
        addGNCButterfly(on: root)
        addGNCStone(on: root)
        addGNCSoil(on: root)
        addGNCCloth(on: root)
        addGNCBase(on: root)
        addGNCShadow(on: root)
        polishSoftLeatherCoverRaceMossCrestMaterials(on: root)
    }

    private static func addGNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherCoverRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNCStems(on root: SCNNode) {
        if root.childNode(withName: "htGNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherCoverRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherCoverRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNCBees(on root: SCNNode) {
        if root.childNode(withName: "htGNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherCoverRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNCDew(on root: SCNNode) {
        if root.childNode(withName: "htGNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherCoverRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherCoverRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherCoverRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNCStone(on root: SCNNode) {
        if root.childNode(withName: "htGNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherCoverRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeatherCoverRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeatherCoverRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNCBase(on root: SCNNode) {
        if root.childNode(withName: "htGNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeatherCoverRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeatherCoverRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherCoverRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
