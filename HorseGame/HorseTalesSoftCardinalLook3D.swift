import SceneKit
import UIKit

/// Soft HT SoftCardinal accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalLook3D {

    static func applyAll(on root: SCNNode) {
        addCrdBlooms(on: root)
        addCrdStems(on: root)
        addCrdLeaves(on: root)
        addCrdBees(on: root)
        addCrdDew(on: root)
        addCrdGrass(on: root)
        addCrdButterfly(on: root)
        addCrdStone(on: root)
        addCrdSoil(on: root)
        addCrdCloth(on: root)
        addCrdBase(on: root)
        addCrdShadow(on: root)
        polishSoftCardinalMaterials(on: root)
    }

    private static func addCrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrdStems(on root: SCNNode) {
        if root.childNode(withName: "htCrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrdBees(on root: SCNNode) {
        if root.childNode(withName: "htCrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrdDew(on root: SCNNode) {
        if root.childNode(withName: "htCrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrdStone(on root: SCNNode) {
        if root.childNode(withName: "htCrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrdBase(on root: SCNNode) {
        if root.childNode(withName: "htCrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
