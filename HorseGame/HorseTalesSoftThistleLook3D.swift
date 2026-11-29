import SceneKit
import UIKit

/// Soft HT SoftThistle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThistleLook3D {

    static func applyAll(on root: SCNNode) {
        addThlBlooms(on: root)
        addThlStems(on: root)
        addThlLeaves(on: root)
        addThlBees(on: root)
        addThlDew(on: root)
        addThlGrass(on: root)
        addThlButterfly(on: root)
        addThlStone(on: root)
        addThlSoil(on: root)
        addThlCloth(on: root)
        addThlBase(on: root)
        addThlShadow(on: root)
        polishSoftThistleMaterials(on: root)
    }

    private static func addThlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThistleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThlStems(on root: SCNNode) {
        if root.childNode(withName: "htThlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThistleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThistleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThlBees(on root: SCNNode) {
        if root.childNode(withName: "htThlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThistleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThlDew(on root: SCNNode) {
        if root.childNode(withName: "htThlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThistleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThlGrass(on root: SCNNode) {
        if root.childNode(withName: "htThlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThistleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThistleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThlStone(on root: SCNNode) {
        if root.childNode(withName: "htThlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThistleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThlSoil(on root: SCNNode) {
        if root.childNode(withName: "htThlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThistleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThlCloth(on root: SCNNode) {
        if root.childNode(withName: "htThlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThistleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThlBase(on root: SCNNode) {
        if root.childNode(withName: "htThlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThistleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThlShadow(on root: SCNNode) {
        if root.childNode(withName: "htThlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThistleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThistleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
