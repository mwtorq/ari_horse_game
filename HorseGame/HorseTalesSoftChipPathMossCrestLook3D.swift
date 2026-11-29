import SceneKit
import UIKit

/// Soft HT SoftChipPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARCBlooms(on: root)
        addARCStems(on: root)
        addARCLeaves(on: root)
        addARCBees(on: root)
        addARCDew(on: root)
        addARCGrass(on: root)
        addARCButterfly(on: root)
        addARCStone(on: root)
        addARCSoil(on: root)
        addARCCloth(on: root)
        addARCBase(on: root)
        addARCShadow(on: root)
        polishSoftChipPathMossCrestMaterials(on: root)
    }

    private static func addARCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARCStems(on root: SCNNode) {
        if root.childNode(withName: "htARCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARCBees(on root: SCNNode) {
        if root.childNode(withName: "htARCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARCDew(on root: SCNNode) {
        if root.childNode(withName: "htARCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARCGrass(on root: SCNNode) {
        if root.childNode(withName: "htARCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARCStone(on root: SCNNode) {
        if root.childNode(withName: "htARCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARCSoil(on root: SCNNode) {
        if root.childNode(withName: "htARCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChipPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARCCloth(on root: SCNNode) {
        if root.childNode(withName: "htARCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChipPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARCBase(on root: SCNNode) {
        if root.childNode(withName: "htARCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChipPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARCShadow(on root: SCNNode) {
        if root.childNode(withName: "htARCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChipPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
