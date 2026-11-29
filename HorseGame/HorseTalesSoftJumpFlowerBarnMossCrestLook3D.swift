import SceneKit
import UIKit

/// Soft HT SoftJumpFlowerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpFlowerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEABlooms(on: root)
        addHEAStems(on: root)
        addHEALeaves(on: root)
        addHEABees(on: root)
        addHEADew(on: root)
        addHEAGrass(on: root)
        addHEAButterfly(on: root)
        addHEAStone(on: root)
        addHEASoil(on: root)
        addHEACloth(on: root)
        addHEABase(on: root)
        addHEAShadow(on: root)
        polishSoftJumpFlowerBarnMossCrestMaterials(on: root)
    }

    private static func addHEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpFlowerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEAStems(on root: SCNNode) {
        if root.childNode(withName: "htHEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpFlowerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpFlowerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEABees(on root: SCNNode) {
        if root.childNode(withName: "htHEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpFlowerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEADew(on root: SCNNode) {
        if root.childNode(withName: "htHEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpFlowerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpFlowerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpFlowerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEAStone(on root: SCNNode) {
        if root.childNode(withName: "htHEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpFlowerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEASoil(on root: SCNNode) {
        if root.childNode(withName: "htHEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFlowerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEACloth(on root: SCNNode) {
        if root.childNode(withName: "htHEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFlowerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEABase(on root: SCNNode) {
        if root.childNode(withName: "htHEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFlowerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpFlowerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpFlowerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
