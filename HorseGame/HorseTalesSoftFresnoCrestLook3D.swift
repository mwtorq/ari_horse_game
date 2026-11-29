import SceneKit
import UIKit

/// Soft HT SoftFresnoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFresnoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFreBlooms(on: root)
        addFreStems(on: root)
        addFreLeaves(on: root)
        addFreBees(on: root)
        addFreDew(on: root)
        addFreGrass(on: root)
        addFreButterfly(on: root)
        addFreStone(on: root)
        addFreSoil(on: root)
        addFreCloth(on: root)
        addFreBase(on: root)
        addFreShadow(on: root)
        polishSoftFresnoCrestMaterials(on: root)
    }

    private static func addFreBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFreBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFresnoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFreStems(on root: SCNNode) {
        if root.childNode(withName: "htFreStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFresnoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFreLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFreLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFresnoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFreBees(on root: SCNNode) {
        if root.childNode(withName: "htFreBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFresnoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFreDew(on root: SCNNode) {
        if root.childNode(withName: "htFreDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFresnoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFreGrass(on root: SCNNode) {
        if root.childNode(withName: "htFreGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFresnoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFreButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFreButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFresnoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFreStone(on root: SCNNode) {
        if root.childNode(withName: "htFreStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFresnoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFreSoil(on root: SCNNode) {
        if root.childNode(withName: "htFreSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFreCloth(on root: SCNNode) {
        if root.childNode(withName: "htFreCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFreBase(on root: SCNNode) {
        if root.childNode(withName: "htFreBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFreShadow(on root: SCNNode) {
        if root.childNode(withName: "htFreShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFreShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFresnoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
