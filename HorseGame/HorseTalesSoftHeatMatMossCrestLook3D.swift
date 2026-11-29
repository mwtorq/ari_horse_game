import SceneKit
import UIKit

/// Soft HT SoftHeatMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPJBlooms(on: root)
        addDPJStems(on: root)
        addDPJLeaves(on: root)
        addDPJBees(on: root)
        addDPJDew(on: root)
        addDPJGrass(on: root)
        addDPJButterfly(on: root)
        addDPJStone(on: root)
        addDPJSoil(on: root)
        addDPJCloth(on: root)
        addDPJBase(on: root)
        addDPJShadow(on: root)
        polishSoftHeatMatMossCrestMaterials(on: root)
    }

    private static func addDPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPJStems(on root: SCNNode) {
        if root.childNode(withName: "htDPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPJBees(on root: SCNNode) {
        if root.childNode(withName: "htDPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPJDew(on root: SCNNode) {
        if root.childNode(withName: "htDPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPJStone(on root: SCNNode) {
        if root.childNode(withName: "htDPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHeatMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHeatMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPJBase(on root: SCNNode) {
        if root.childNode(withName: "htDPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHeatMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHeatMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
