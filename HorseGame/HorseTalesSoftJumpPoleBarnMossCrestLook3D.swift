import SceneKit
import UIKit

/// Soft HT SoftJumpPoleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpPoleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDYBlooms(on: root)
        addHDYStems(on: root)
        addHDYLeaves(on: root)
        addHDYBees(on: root)
        addHDYDew(on: root)
        addHDYGrass(on: root)
        addHDYButterfly(on: root)
        addHDYStone(on: root)
        addHDYSoil(on: root)
        addHDYCloth(on: root)
        addHDYBase(on: root)
        addHDYShadow(on: root)
        polishSoftJumpPoleBarnMossCrestMaterials(on: root)
    }

    private static func addHDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpPoleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDYStems(on root: SCNNode) {
        if root.childNode(withName: "htHDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpPoleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpPoleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDYBees(on root: SCNNode) {
        if root.childNode(withName: "htHDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpPoleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDYDew(on root: SCNNode) {
        if root.childNode(withName: "htHDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpPoleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpPoleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpPoleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDYStone(on root: SCNNode) {
        if root.childNode(withName: "htHDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpPoleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpPoleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpPoleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDYBase(on root: SCNNode) {
        if root.childNode(withName: "htHDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpPoleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJumpPoleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpPoleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
