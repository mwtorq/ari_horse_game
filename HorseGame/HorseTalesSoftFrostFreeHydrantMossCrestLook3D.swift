import SceneKit
import UIKit

/// Soft HT SoftFrostFreeHydrantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostFreeHydrantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYPBlooms(on: root)
        addFYPStems(on: root)
        addFYPLeaves(on: root)
        addFYPBees(on: root)
        addFYPDew(on: root)
        addFYPGrass(on: root)
        addFYPButterfly(on: root)
        addFYPStone(on: root)
        addFYPSoil(on: root)
        addFYPCloth(on: root)
        addFYPBase(on: root)
        addFYPShadow(on: root)
        polishSoftFrostFreeHydrantMossCrestMaterials(on: root)
    }

    private static func addFYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostFreeHydrantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYPStems(on root: SCNNode) {
        if root.childNode(withName: "htFYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostFreeHydrantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostFreeHydrantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYPBees(on root: SCNNode) {
        if root.childNode(withName: "htFYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostFreeHydrantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYPDew(on root: SCNNode) {
        if root.childNode(withName: "htFYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostFreeHydrantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostFreeHydrantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostFreeHydrantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYPStone(on root: SCNNode) {
        if root.childNode(withName: "htFYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostFreeHydrantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrostFreeHydrantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrostFreeHydrantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYPBase(on root: SCNNode) {
        if root.childNode(withName: "htFYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrostFreeHydrantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrostFreeHydrantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostFreeHydrantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
