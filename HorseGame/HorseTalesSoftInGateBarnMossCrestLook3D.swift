import SceneKit
import UIKit

/// Soft HT SoftInGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOJBlooms(on: root)
        addFOJStems(on: root)
        addFOJLeaves(on: root)
        addFOJBees(on: root)
        addFOJDew(on: root)
        addFOJGrass(on: root)
        addFOJButterfly(on: root)
        addFOJStone(on: root)
        addFOJSoil(on: root)
        addFOJCloth(on: root)
        addFOJBase(on: root)
        addFOJShadow(on: root)
        polishSoftInGateBarnMossCrestMaterials(on: root)
    }

    private static func addFOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softInGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOJStems(on root: SCNNode) {
        if root.childNode(withName: "htFOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softInGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softInGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOJBees(on root: SCNNode) {
        if root.childNode(withName: "htFOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softInGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOJDew(on root: SCNNode) {
        if root.childNode(withName: "htFOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softInGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softInGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softInGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOJStone(on root: SCNNode) {
        if root.childNode(withName: "htFOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softInGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOJBase(on root: SCNNode) {
        if root.childNode(withName: "htFOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
