import SceneKit
import UIKit

/// Soft HT SoftInverterBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInverterBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBYBlooms(on: root)
        addEBYStems(on: root)
        addEBYLeaves(on: root)
        addEBYBees(on: root)
        addEBYDew(on: root)
        addEBYGrass(on: root)
        addEBYButterfly(on: root)
        addEBYStone(on: root)
        addEBYSoil(on: root)
        addEBYCloth(on: root)
        addEBYBase(on: root)
        addEBYShadow(on: root)
        polishSoftInverterBoxMossCrestMaterials(on: root)
    }

    private static func addEBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInverterBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBYStems(on root: SCNNode) {
        if root.childNode(withName: "htEBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInverterBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInverterBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBYBees(on root: SCNNode) {
        if root.childNode(withName: "htEBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInverterBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBYDew(on root: SCNNode) {
        if root.childNode(withName: "htEBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInverterBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInverterBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInverterBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBYStone(on root: SCNNode) {
        if root.childNode(withName: "htEBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInverterBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInverterBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInverterBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBYBase(on root: SCNNode) {
        if root.childNode(withName: "htEBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInverterBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInverterBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInverterBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
