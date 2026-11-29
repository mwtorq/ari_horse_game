import SceneKit
import UIKit

/// Soft HT SoftHelmetShellBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetShellBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICMBlooms(on: root)
        addICMStems(on: root)
        addICMLeaves(on: root)
        addICMBees(on: root)
        addICMDew(on: root)
        addICMGrass(on: root)
        addICMButterfly(on: root)
        addICMStone(on: root)
        addICMSoil(on: root)
        addICMCloth(on: root)
        addICMBase(on: root)
        addICMShadow(on: root)
        polishSoftHelmetShellBarnMossCrestMaterials(on: root)
    }

    private static func addICMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetShellBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICMStems(on root: SCNNode) {
        if root.childNode(withName: "htICMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetShellBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetShellBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICMBees(on root: SCNNode) {
        if root.childNode(withName: "htICMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetShellBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICMDew(on root: SCNNode) {
        if root.childNode(withName: "htICMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetShellBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICMGrass(on root: SCNNode) {
        if root.childNode(withName: "htICMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetShellBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetShellBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICMStone(on root: SCNNode) {
        if root.childNode(withName: "htICMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetShellBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICMSoil(on root: SCNNode) {
        if root.childNode(withName: "htICMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetShellBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICMCloth(on root: SCNNode) {
        if root.childNode(withName: "htICMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetShellBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICMBase(on root: SCNNode) {
        if root.childNode(withName: "htICMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetShellBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICMShadow(on root: SCNNode) {
        if root.childNode(withName: "htICMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetShellBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetShellBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
