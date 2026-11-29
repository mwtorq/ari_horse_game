import SceneKit
import UIKit

/// Soft HT SoftCarrot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarrotLook3D {

    static func applyAll(on root: SCNNode) {
        addCrtBlooms(on: root)
        addCrtStems(on: root)
        addCrtLeaves(on: root)
        addCrtBees(on: root)
        addCrtDew(on: root)
        addCrtGrass(on: root)
        addCrtButterfly(on: root)
        addCrtStone(on: root)
        addCrtSoil(on: root)
        addCrtCloth(on: root)
        addCrtBase(on: root)
        addCrtShadow(on: root)
        polishSoftCarrotMaterials(on: root)
    }

    private static func addCrtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarrotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrtStems(on root: SCNNode) {
        if root.childNode(withName: "htCrtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarrotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarrotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrtBees(on root: SCNNode) {
        if root.childNode(withName: "htCrtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarrotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrtDew(on root: SCNNode) {
        if root.childNode(withName: "htCrtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarrotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrtGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarrotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarrotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrtStone(on root: SCNNode) {
        if root.childNode(withName: "htCrtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarrotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrtSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrotSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrtCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrotCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrtBase(on root: SCNNode) {
        if root.childNode(withName: "htCrtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrotBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrtShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrotShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarrotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
