import SceneKit
import UIKit

/// Soft HT SoftGroundPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbfBlooms(on: root)
        addWbfStems(on: root)
        addWbfLeaves(on: root)
        addWbfBees(on: root)
        addWbfDew(on: root)
        addWbfGrass(on: root)
        addWbfButterfly(on: root)
        addWbfStone(on: root)
        addWbfSoil(on: root)
        addWbfCloth(on: root)
        addWbfBase(on: root)
        addWbfShadow(on: root)
        polishSoftGroundPoleMossCrestMaterials(on: root)
    }

    private static func addWbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbfStems(on root: SCNNode) {
        if root.childNode(withName: "htWbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbfBees(on root: SCNNode) {
        if root.childNode(withName: "htWbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbfDew(on root: SCNNode) {
        if root.childNode(withName: "htWbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbfStone(on root: SCNNode) {
        if root.childNode(withName: "htWbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbfBase(on root: SCNNode) {
        if root.childNode(withName: "htWbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
