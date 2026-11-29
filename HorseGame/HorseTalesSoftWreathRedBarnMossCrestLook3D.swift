import SceneKit
import UIKit

/// Soft HT SoftWreathRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEYBlooms(on: root)
        addJEYStems(on: root)
        addJEYLeaves(on: root)
        addJEYBees(on: root)
        addJEYDew(on: root)
        addJEYGrass(on: root)
        addJEYButterfly(on: root)
        addJEYStone(on: root)
        addJEYSoil(on: root)
        addJEYCloth(on: root)
        addJEYBase(on: root)
        addJEYShadow(on: root)
        polishSoftWreathRedBarnMossCrestMaterials(on: root)
    }

    private static func addJEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEYStems(on root: SCNNode) {
        if root.childNode(withName: "htJEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEYBees(on root: SCNNode) {
        if root.childNode(withName: "htJEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEYDew(on root: SCNNode) {
        if root.childNode(withName: "htJEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEYStone(on root: SCNNode) {
        if root.childNode(withName: "htJEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEYBase(on root: SCNNode) {
        if root.childNode(withName: "htJEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
