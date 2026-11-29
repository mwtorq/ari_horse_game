import SceneKit
import UIKit

/// Soft HT SoftDeadnettle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeadnettleLook3D {

    static func applyAll(on root: SCNNode) {
        addDntBlooms(on: root)
        addDntStems(on: root)
        addDntLeaves(on: root)
        addDntBees(on: root)
        addDntDew(on: root)
        addDntGrass(on: root)
        addDntButterfly(on: root)
        addDntStone(on: root)
        addDntSoil(on: root)
        addDntCloth(on: root)
        addDntBase(on: root)
        addDntShadow(on: root)
        polishSoftDeadnettleMaterials(on: root)
    }

    private static func addDntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeadnettleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDntStems(on root: SCNNode) {
        if root.childNode(withName: "htDntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeadnettleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeadnettleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDntBees(on root: SCNNode) {
        if root.childNode(withName: "htDntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeadnettleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDntDew(on root: SCNNode) {
        if root.childNode(withName: "htDntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeadnettleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDntGrass(on root: SCNNode) {
        if root.childNode(withName: "htDntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeadnettleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeadnettleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDntStone(on root: SCNNode) {
        if root.childNode(withName: "htDntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeadnettleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDntSoil(on root: SCNNode) {
        if root.childNode(withName: "htDntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeadnettleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDntCloth(on root: SCNNode) {
        if root.childNode(withName: "htDntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeadnettleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDntBase(on root: SCNNode) {
        if root.childNode(withName: "htDntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeadnettleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDntShadow(on root: SCNNode) {
        if root.childNode(withName: "htDntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeadnettleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeadnettleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
