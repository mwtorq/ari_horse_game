import SceneKit
import UIKit

/// Soft HT SoftDitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDiuBlooms(on: root)
        addDiuStems(on: root)
        addDiuLeaves(on: root)
        addDiuBees(on: root)
        addDiuDew(on: root)
        addDiuGrass(on: root)
        addDiuButterfly(on: root)
        addDiuStone(on: root)
        addDiuSoil(on: root)
        addDiuCloth(on: root)
        addDiuBase(on: root)
        addDiuShadow(on: root)
        polishSoftDitchMossCrestMaterials(on: root)
    }

    private static func addDiuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDiuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiuStems(on root: SCNNode) {
        if root.childNode(withName: "htDiuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDiuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDiuBees(on root: SCNNode) {
        if root.childNode(withName: "htDiuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiuDew(on root: SCNNode) {
        if root.childNode(withName: "htDiuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDiuGrass(on root: SCNNode) {
        if root.childNode(withName: "htDiuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDiuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDiuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiuStone(on root: SCNNode) {
        if root.childNode(withName: "htDiuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiuSoil(on root: SCNNode) {
        if root.childNode(withName: "htDiuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiuCloth(on root: SCNNode) {
        if root.childNode(withName: "htDiuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiuBase(on root: SCNNode) {
        if root.childNode(withName: "htDiuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiuShadow(on root: SCNNode) {
        if root.childNode(withName: "htDiuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
