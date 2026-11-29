import SceneKit
import UIKit

/// Soft HT SoftInkMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLYBlooms(on: root)
        addJLYStems(on: root)
        addJLYLeaves(on: root)
        addJLYBees(on: root)
        addJLYDew(on: root)
        addJLYGrass(on: root)
        addJLYButterfly(on: root)
        addJLYStone(on: root)
        addJLYSoil(on: root)
        addJLYCloth(on: root)
        addJLYBase(on: root)
        addJLYShadow(on: root)
        polishSoftInkMountBarnMossCrestMaterials(on: root)
    }

    private static func addJLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLYStems(on root: SCNNode) {
        if root.childNode(withName: "htJLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLYBees(on root: SCNNode) {
        if root.childNode(withName: "htJLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLYDew(on root: SCNNode) {
        if root.childNode(withName: "htJLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLYStone(on root: SCNNode) {
        if root.childNode(withName: "htJLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLYBase(on root: SCNNode) {
        if root.childNode(withName: "htJLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
