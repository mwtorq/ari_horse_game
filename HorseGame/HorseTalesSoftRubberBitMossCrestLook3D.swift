import SceneKit
import UIKit

/// Soft HT SoftRubberBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXHBlooms(on: root)
        addAXHStems(on: root)
        addAXHLeaves(on: root)
        addAXHBees(on: root)
        addAXHDew(on: root)
        addAXHGrass(on: root)
        addAXHButterfly(on: root)
        addAXHStone(on: root)
        addAXHSoil(on: root)
        addAXHCloth(on: root)
        addAXHBase(on: root)
        addAXHShadow(on: root)
        polishSoftRubberBitMossCrestMaterials(on: root)
    }

    private static func addAXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXHStems(on root: SCNNode) {
        if root.childNode(withName: "htAXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXHBees(on root: SCNNode) {
        if root.childNode(withName: "htAXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXHDew(on root: SCNNode) {
        if root.childNode(withName: "htAXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXHStone(on root: SCNNode) {
        if root.childNode(withName: "htAXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXHBase(on root: SCNNode) {
        if root.childNode(withName: "htAXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
