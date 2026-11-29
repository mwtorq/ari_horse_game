import SceneKit
import UIKit

/// Soft HT SoftRodLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJLBlooms(on: root)
        addKJLStems(on: root)
        addKJLLeaves(on: root)
        addKJLBees(on: root)
        addKJLDew(on: root)
        addKJLGrass(on: root)
        addKJLButterfly(on: root)
        addKJLStone(on: root)
        addKJLSoil(on: root)
        addKJLCloth(on: root)
        addKJLBase(on: root)
        addKJLShadow(on: root)
        polishSoftRodLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJLStems(on root: SCNNode) {
        if root.childNode(withName: "htKJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJLBees(on root: SCNNode) {
        if root.childNode(withName: "htKJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJLDew(on root: SCNNode) {
        if root.childNode(withName: "htKJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJLStone(on root: SCNNode) {
        if root.childNode(withName: "htKJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJLBase(on root: SCNNode) {
        if root.childNode(withName: "htKJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
