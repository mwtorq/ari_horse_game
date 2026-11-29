import SceneKit
import UIKit

/// Soft HT SoftEdamame accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdamameLook3D {

    static func applyAll(on root: SCNNode) {
        addSedBlooms(on: root)
        addSedStems(on: root)
        addSedLeaves(on: root)
        addSedBees(on: root)
        addSedDew(on: root)
        addSedGrass(on: root)
        addSedButterfly(on: root)
        addSedStone(on: root)
        addSedSoil(on: root)
        addSedCloth(on: root)
        addSedBase(on: root)
        addSedShadow(on: root)
        polishSoftEdamameMaterials(on: root)
    }

    private static func addSedBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSedBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdamameBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSedStems(on root: SCNNode) {
        if root.childNode(withName: "htSedStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdamameStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSedLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSedLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdamameLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSedBees(on root: SCNNode) {
        if root.childNode(withName: "htSedBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdamameBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSedDew(on root: SCNNode) {
        if root.childNode(withName: "htSedDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdamameDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSedGrass(on root: SCNNode) {
        if root.childNode(withName: "htSedGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdamameGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSedButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSedButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdamameButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSedStone(on root: SCNNode) {
        if root.childNode(withName: "htSedStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdamameStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSedSoil(on root: SCNNode) {
        if root.childNode(withName: "htSedSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdamameSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSedCloth(on root: SCNNode) {
        if root.childNode(withName: "htSedCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdamameCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSedBase(on root: SCNNode) {
        if root.childNode(withName: "htSedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdamameBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSedShadow(on root: SCNNode) {
        if root.childNode(withName: "htSedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSedShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdamameShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdamameMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
