import SceneKit
import UIKit

/// Soft HT SoftRodRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIMBlooms(on: root)
        addKIMStems(on: root)
        addKIMLeaves(on: root)
        addKIMBees(on: root)
        addKIMDew(on: root)
        addKIMGrass(on: root)
        addKIMButterfly(on: root)
        addKIMStone(on: root)
        addKIMSoil(on: root)
        addKIMCloth(on: root)
        addKIMBase(on: root)
        addKIMShadow(on: root)
        polishSoftRodRedBarnMossCrestMaterials(on: root)
    }

    private static func addKIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIMStems(on root: SCNNode) {
        if root.childNode(withName: "htKIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIMBees(on root: SCNNode) {
        if root.childNode(withName: "htKIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIMDew(on root: SCNNode) {
        if root.childNode(withName: "htKIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIMStone(on root: SCNNode) {
        if root.childNode(withName: "htKIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIMBase(on root: SCNNode) {
        if root.childNode(withName: "htKIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
