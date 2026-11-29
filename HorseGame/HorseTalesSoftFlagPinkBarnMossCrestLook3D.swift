import SceneKit
import UIKit

/// Soft HT SoftFlagPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWIBlooms(on: root)
        addIWIStems(on: root)
        addIWILeaves(on: root)
        addIWIBees(on: root)
        addIWIDew(on: root)
        addIWIGrass(on: root)
        addIWIButterfly(on: root)
        addIWIStone(on: root)
        addIWISoil(on: root)
        addIWICloth(on: root)
        addIWIBase(on: root)
        addIWIShadow(on: root)
        polishSoftFlagPinkBarnMossCrestMaterials(on: root)
    }

    private static func addIWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWIStems(on root: SCNNode) {
        if root.childNode(withName: "htIWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWIBees(on root: SCNNode) {
        if root.childNode(withName: "htIWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWIDew(on root: SCNNode) {
        if root.childNode(withName: "htIWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWIStone(on root: SCNNode) {
        if root.childNode(withName: "htIWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWISoil(on root: SCNNode) {
        if root.childNode(withName: "htIWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWICloth(on root: SCNNode) {
        if root.childNode(withName: "htIWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWIBase(on root: SCNNode) {
        if root.childNode(withName: "htIWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
