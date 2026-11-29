import SceneKit
import UIKit

/// Soft HT SoftReinsWebMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsWebMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJDBlooms(on: root)
        addFJDStems(on: root)
        addFJDLeaves(on: root)
        addFJDBees(on: root)
        addFJDDew(on: root)
        addFJDGrass(on: root)
        addFJDButterfly(on: root)
        addFJDStone(on: root)
        addFJDSoil(on: root)
        addFJDCloth(on: root)
        addFJDBase(on: root)
        addFJDShadow(on: root)
        polishSoftReinsWebMossCrestMaterials(on: root)
    }

    private static func addFJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsWebMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJDStems(on root: SCNNode) {
        if root.childNode(withName: "htFJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsWebMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsWebMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJDBees(on root: SCNNode) {
        if root.childNode(withName: "htFJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsWebMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJDDew(on root: SCNNode) {
        if root.childNode(withName: "htFJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsWebMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsWebMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsWebMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJDStone(on root: SCNNode) {
        if root.childNode(withName: "htFJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsWebMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJDBase(on root: SCNNode) {
        if root.childNode(withName: "htFJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsWebMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
