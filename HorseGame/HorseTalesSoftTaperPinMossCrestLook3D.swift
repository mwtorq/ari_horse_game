import SceneKit
import UIKit

/// Soft HT SoftTaperPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTaperPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQJBlooms(on: root)
        addCQJStems(on: root)
        addCQJLeaves(on: root)
        addCQJBees(on: root)
        addCQJDew(on: root)
        addCQJGrass(on: root)
        addCQJButterfly(on: root)
        addCQJStone(on: root)
        addCQJSoil(on: root)
        addCQJCloth(on: root)
        addCQJBase(on: root)
        addCQJShadow(on: root)
        polishSoftTaperPinMossCrestMaterials(on: root)
    }

    private static func addCQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTaperPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQJStems(on root: SCNNode) {
        if root.childNode(withName: "htCQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTaperPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTaperPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQJBees(on root: SCNNode) {
        if root.childNode(withName: "htCQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTaperPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQJDew(on root: SCNNode) {
        if root.childNode(withName: "htCQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTaperPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTaperPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTaperPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQJStone(on root: SCNNode) {
        if root.childNode(withName: "htCQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTaperPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTaperPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTaperPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQJBase(on root: SCNNode) {
        if root.childNode(withName: "htCQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTaperPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTaperPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTaperPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
