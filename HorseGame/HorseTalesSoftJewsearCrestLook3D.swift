import SceneKit
import UIKit

/// Soft HT SoftJewsearCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJewsearCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNuuBlooms(on: root)
        addNuuStems(on: root)
        addNuuLeaves(on: root)
        addNuuBees(on: root)
        addNuuDew(on: root)
        addNuuGrass(on: root)
        addNuuButterfly(on: root)
        addNuuStone(on: root)
        addNuuSoil(on: root)
        addNuuCloth(on: root)
        addNuuBase(on: root)
        addNuuShadow(on: root)
        polishSoftJewsearCrestMaterials(on: root)
    }

    private static func addNuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJewsearCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNuuStems(on root: SCNNode) {
        if root.childNode(withName: "htNuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJewsearCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJewsearCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNuuBees(on root: SCNNode) {
        if root.childNode(withName: "htNuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJewsearCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNuuDew(on root: SCNNode) {
        if root.childNode(withName: "htNuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJewsearCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htNuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJewsearCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJewsearCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNuuStone(on root: SCNNode) {
        if root.childNode(withName: "htNuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJewsearCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htNuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJewsearCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htNuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJewsearCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNuuBase(on root: SCNNode) {
        if root.childNode(withName: "htNuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJewsearCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htNuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNuuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJewsearCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJewsearCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
