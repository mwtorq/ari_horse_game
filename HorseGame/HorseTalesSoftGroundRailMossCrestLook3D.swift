import SceneKit
import UIKit

/// Soft HT SoftGroundRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYRBlooms(on: root)
        addAYRStems(on: root)
        addAYRLeaves(on: root)
        addAYRBees(on: root)
        addAYRDew(on: root)
        addAYRGrass(on: root)
        addAYRButterfly(on: root)
        addAYRStone(on: root)
        addAYRSoil(on: root)
        addAYRCloth(on: root)
        addAYRBase(on: root)
        addAYRShadow(on: root)
        polishSoftGroundRailMossCrestMaterials(on: root)
    }

    private static func addAYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYRStems(on root: SCNNode) {
        if root.childNode(withName: "htAYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYRBees(on root: SCNNode) {
        if root.childNode(withName: "htAYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYRDew(on root: SCNNode) {
        if root.childNode(withName: "htAYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYRStone(on root: SCNNode) {
        if root.childNode(withName: "htAYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYRBase(on root: SCNNode) {
        if root.childNode(withName: "htAYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYRShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
