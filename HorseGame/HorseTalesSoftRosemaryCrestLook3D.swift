import SceneKit
import UIKit

/// Soft HT SoftRosemaryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosemaryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRotBlooms(on: root)
        addRotStems(on: root)
        addRotLeaves(on: root)
        addRotBees(on: root)
        addRotDew(on: root)
        addRotGrass(on: root)
        addRotButterfly(on: root)
        addRotStone(on: root)
        addRotSoil(on: root)
        addRotCloth(on: root)
        addRotBase(on: root)
        addRotShadow(on: root)
        polishSoftRosemaryCrestMaterials(on: root)
    }

    private static func addRotBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRotBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosemaryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRotStems(on root: SCNNode) {
        if root.childNode(withName: "htRotStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosemaryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRotLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRotLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosemaryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRotBees(on root: SCNNode) {
        if root.childNode(withName: "htRotBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosemaryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRotDew(on root: SCNNode) {
        if root.childNode(withName: "htRotDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosemaryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRotGrass(on root: SCNNode) {
        if root.childNode(withName: "htRotGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosemaryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRotButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRotButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosemaryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRotStone(on root: SCNNode) {
        if root.childNode(withName: "htRotStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosemaryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRotSoil(on root: SCNNode) {
        if root.childNode(withName: "htRotSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRotCloth(on root: SCNNode) {
        if root.childNode(withName: "htRotCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRotBase(on root: SCNNode) {
        if root.childNode(withName: "htRotBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRotShadow(on root: SCNNode) {
        if root.childNode(withName: "htRotShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRotShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosemaryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
