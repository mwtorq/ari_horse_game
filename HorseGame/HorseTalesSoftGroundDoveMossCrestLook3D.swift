import SceneKit
import UIKit

/// Soft HT SoftGroundDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMZBlooms(on: root)
        addBMZStems(on: root)
        addBMZLeaves(on: root)
        addBMZBees(on: root)
        addBMZDew(on: root)
        addBMZGrass(on: root)
        addBMZButterfly(on: root)
        addBMZStone(on: root)
        addBMZSoil(on: root)
        addBMZCloth(on: root)
        addBMZBase(on: root)
        addBMZShadow(on: root)
        polishSoftGroundDoveMossCrestMaterials(on: root)
    }

    private static func addBMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMZStems(on root: SCNNode) {
        if root.childNode(withName: "htBMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMZBees(on root: SCNNode) {
        if root.childNode(withName: "htBMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMZDew(on root: SCNNode) {
        if root.childNode(withName: "htBMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMZStone(on root: SCNNode) {
        if root.childNode(withName: "htBMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMZBase(on root: SCNNode) {
        if root.childNode(withName: "htBMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
