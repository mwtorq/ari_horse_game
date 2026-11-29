import SceneKit
import UIKit

/// Soft HT SoftFlagTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXIBlooms(on: root)
        addIXIStems(on: root)
        addIXILeaves(on: root)
        addIXIBees(on: root)
        addIXIDew(on: root)
        addIXIGrass(on: root)
        addIXIButterfly(on: root)
        addIXIStone(on: root)
        addIXISoil(on: root)
        addIXICloth(on: root)
        addIXIBase(on: root)
        addIXIShadow(on: root)
        polishSoftFlagTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXIStems(on root: SCNNode) {
        if root.childNode(withName: "htIXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXIBees(on root: SCNNode) {
        if root.childNode(withName: "htIXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXIDew(on root: SCNNode) {
        if root.childNode(withName: "htIXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXIStone(on root: SCNNode) {
        if root.childNode(withName: "htIXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXISoil(on root: SCNNode) {
        if root.childNode(withName: "htIXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXICloth(on root: SCNNode) {
        if root.childNode(withName: "htIXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXIBase(on root: SCNNode) {
        if root.childNode(withName: "htIXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
