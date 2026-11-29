import SceneKit
import UIKit

/// Soft HT SoftGroundsel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundselLook3D {

    static func applyAll(on root: SCNNode) {
        addGndBlooms(on: root)
        addGndStems(on: root)
        addGndLeaves(on: root)
        addGndBees(on: root)
        addGndDew(on: root)
        addGndGrass(on: root)
        addGndButterfly(on: root)
        addGndStone(on: root)
        addGndSoil(on: root)
        addGndCloth(on: root)
        addGndBase(on: root)
        addGndShadow(on: root)
        polishSoftGroundselMaterials(on: root)
    }

    private static func addGndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundselBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGndStems(on root: SCNNode) {
        if root.childNode(withName: "htGndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundselStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundselLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGndBees(on root: SCNNode) {
        if root.childNode(withName: "htGndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundselBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGndDew(on root: SCNNode) {
        if root.childNode(withName: "htGndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundselDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGndGrass(on root: SCNNode) {
        if root.childNode(withName: "htGndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundselGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundselButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGndStone(on root: SCNNode) {
        if root.childNode(withName: "htGndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundselStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGndSoil(on root: SCNNode) {
        if root.childNode(withName: "htGndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroundselSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGndCloth(on root: SCNNode) {
        if root.childNode(withName: "htGndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroundselCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGndBase(on root: SCNNode) {
        if root.childNode(withName: "htGndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroundselBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGndShadow(on root: SCNNode) {
        if root.childNode(withName: "htGndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGndShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroundselShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundselMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
