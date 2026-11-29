import SceneKit
import UIKit

/// Soft HT SoftInkRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLCBlooms(on: root)
        addJLCStems(on: root)
        addJLCLeaves(on: root)
        addJLCBees(on: root)
        addJLCDew(on: root)
        addJLCGrass(on: root)
        addJLCButterfly(on: root)
        addJLCStone(on: root)
        addJLCSoil(on: root)
        addJLCCloth(on: root)
        addJLCBase(on: root)
        addJLCShadow(on: root)
        polishSoftInkRedBarnMossCrestMaterials(on: root)
    }

    private static func addJLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLCStems(on root: SCNNode) {
        if root.childNode(withName: "htJLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLCBees(on root: SCNNode) {
        if root.childNode(withName: "htJLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLCDew(on root: SCNNode) {
        if root.childNode(withName: "htJLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLCStone(on root: SCNNode) {
        if root.childNode(withName: "htJLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLCBase(on root: SCNNode) {
        if root.childNode(withName: "htJLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
