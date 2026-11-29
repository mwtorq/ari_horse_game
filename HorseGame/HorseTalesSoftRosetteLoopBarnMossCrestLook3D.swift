import SceneKit
import UIKit

/// Soft HT SoftRosetteLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISIBlooms(on: root)
        addISIStems(on: root)
        addISILeaves(on: root)
        addISIBees(on: root)
        addISIDew(on: root)
        addISIGrass(on: root)
        addISIButterfly(on: root)
        addISIStone(on: root)
        addISISoil(on: root)
        addISICloth(on: root)
        addISIBase(on: root)
        addISIShadow(on: root)
        polishSoftRosetteLoopBarnMossCrestMaterials(on: root)
    }

    private static func addISIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISIStems(on root: SCNNode) {
        if root.childNode(withName: "htISIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISILeaves(on root: SCNNode) {
        if root.childNode(withName: "htISILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISIBees(on root: SCNNode) {
        if root.childNode(withName: "htISIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISIDew(on root: SCNNode) {
        if root.childNode(withName: "htISIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISIGrass(on root: SCNNode) {
        if root.childNode(withName: "htISIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISIStone(on root: SCNNode) {
        if root.childNode(withName: "htISIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISISoil(on root: SCNNode) {
        if root.childNode(withName: "htISISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISICloth(on root: SCNNode) {
        if root.childNode(withName: "htISICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISIBase(on root: SCNNode) {
        if root.childNode(withName: "htISIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISIShadow(on root: SCNNode) {
        if root.childNode(withName: "htISIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
