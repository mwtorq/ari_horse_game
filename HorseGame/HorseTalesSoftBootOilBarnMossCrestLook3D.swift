import SceneKit
import UIKit

/// Soft HT SoftBootOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFHBlooms(on: root)
        addIFHStems(on: root)
        addIFHLeaves(on: root)
        addIFHBees(on: root)
        addIFHDew(on: root)
        addIFHGrass(on: root)
        addIFHButterfly(on: root)
        addIFHStone(on: root)
        addIFHSoil(on: root)
        addIFHCloth(on: root)
        addIFHBase(on: root)
        addIFHShadow(on: root)
        polishSoftBootOilBarnMossCrestMaterials(on: root)
    }

    private static func addIFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFHStems(on root: SCNNode) {
        if root.childNode(withName: "htIFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFHBees(on root: SCNNode) {
        if root.childNode(withName: "htIFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFHDew(on root: SCNNode) {
        if root.childNode(withName: "htIFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFHStone(on root: SCNNode) {
        if root.childNode(withName: "htIFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFHBase(on root: SCNNode) {
        if root.childNode(withName: "htIFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
