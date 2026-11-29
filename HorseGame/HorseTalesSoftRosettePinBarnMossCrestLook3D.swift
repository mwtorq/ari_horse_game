import SceneKit
import UIKit

/// Soft HT SoftRosettePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosettePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISJBlooms(on: root)
        addISJStems(on: root)
        addISJLeaves(on: root)
        addISJBees(on: root)
        addISJDew(on: root)
        addISJGrass(on: root)
        addISJButterfly(on: root)
        addISJStone(on: root)
        addISJSoil(on: root)
        addISJCloth(on: root)
        addISJBase(on: root)
        addISJShadow(on: root)
        polishSoftRosettePinBarnMossCrestMaterials(on: root)
    }

    private static func addISJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosettePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISJStems(on root: SCNNode) {
        if root.childNode(withName: "htISJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosettePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosettePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISJBees(on root: SCNNode) {
        if root.childNode(withName: "htISJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosettePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISJDew(on root: SCNNode) {
        if root.childNode(withName: "htISJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosettePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISJGrass(on root: SCNNode) {
        if root.childNode(withName: "htISJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosettePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosettePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISJStone(on root: SCNNode) {
        if root.childNode(withName: "htISJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosettePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISJSoil(on root: SCNNode) {
        if root.childNode(withName: "htISJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosettePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISJCloth(on root: SCNNode) {
        if root.childNode(withName: "htISJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosettePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISJBase(on root: SCNNode) {
        if root.childNode(withName: "htISJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosettePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISJShadow(on root: SCNNode) {
        if root.childNode(withName: "htISJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosettePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosettePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
