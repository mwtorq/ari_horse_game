import SceneKit
import UIKit

/// Soft HT SoftRodMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJIBlooms(on: root)
        addKJIStems(on: root)
        addKJILeaves(on: root)
        addKJIBees(on: root)
        addKJIDew(on: root)
        addKJIGrass(on: root)
        addKJIButterfly(on: root)
        addKJIStone(on: root)
        addKJISoil(on: root)
        addKJICloth(on: root)
        addKJIBase(on: root)
        addKJIShadow(on: root)
        polishSoftRodMountBarnMossCrestMaterials(on: root)
    }

    private static func addKJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJIStems(on root: SCNNode) {
        if root.childNode(withName: "htKJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJIBees(on root: SCNNode) {
        if root.childNode(withName: "htKJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJIDew(on root: SCNNode) {
        if root.childNode(withName: "htKJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJIStone(on root: SCNNode) {
        if root.childNode(withName: "htKJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJISoil(on root: SCNNode) {
        if root.childNode(withName: "htKJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJICloth(on root: SCNNode) {
        if root.childNode(withName: "htKJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJIBase(on root: SCNNode) {
        if root.childNode(withName: "htKJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
