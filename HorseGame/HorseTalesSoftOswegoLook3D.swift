import SceneKit
import UIKit

/// Soft HT SoftOswego accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOswegoLook3D {

    static func applyAll(on root: SCNNode) {
        addOswBlooms(on: root)
        addOswStems(on: root)
        addOswLeaves(on: root)
        addOswBees(on: root)
        addOswDew(on: root)
        addOswGrass(on: root)
        addOswButterfly(on: root)
        addOswStone(on: root)
        addOswSoil(on: root)
        addOswCloth(on: root)
        addOswBase(on: root)
        addOswShadow(on: root)
        polishSoftOswegoMaterials(on: root)
    }

    private static func addOswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOswegoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOswStems(on root: SCNNode) {
        if root.childNode(withName: "htOswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOswegoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOswegoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOswBees(on root: SCNNode) {
        if root.childNode(withName: "htOswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOswegoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOswDew(on root: SCNNode) {
        if root.childNode(withName: "htOswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOswegoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOswGrass(on root: SCNNode) {
        if root.childNode(withName: "htOswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOswegoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOswegoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOswStone(on root: SCNNode) {
        if root.childNode(withName: "htOswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOswegoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOswSoil(on root: SCNNode) {
        if root.childNode(withName: "htOswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOswCloth(on root: SCNNode) {
        if root.childNode(withName: "htOswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOswBase(on root: SCNNode) {
        if root.childNode(withName: "htOswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOswShadow(on root: SCNNode) {
        if root.childNode(withName: "htOswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOswShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOswegoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
