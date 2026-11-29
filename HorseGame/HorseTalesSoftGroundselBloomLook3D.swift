import SceneKit
import UIKit

/// Soft HT SoftGroundselBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundselBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addGsbBlooms(on: root)
        addGsbStems(on: root)
        addGsbLeaves(on: root)
        addGsbBees(on: root)
        addGsbDew(on: root)
        addGsbGrass(on: root)
        addGsbButterfly(on: root)
        addGsbStone(on: root)
        addGsbSoil(on: root)
        addGsbCloth(on: root)
        addGsbBase(on: root)
        addGsbShadow(on: root)
        polishSoftGroundselBloomMaterials(on: root)
    }

    private static func addGsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundselBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsbStems(on root: SCNNode) {
        if root.childNode(withName: "htGsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundselBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundselBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGsbBees(on root: SCNNode) {
        if root.childNode(withName: "htGsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundselBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsbDew(on root: SCNNode) {
        if root.childNode(withName: "htGsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundselBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htGsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundselBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundselBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGsbStone(on root: SCNNode) {
        if root.childNode(withName: "htGsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundselBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htGsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htGsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsbBase(on root: SCNNode) {
        if root.childNode(withName: "htGsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htGsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGsbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundselBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
