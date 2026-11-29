import SceneKit
import UIKit

/// Soft HT SoftPennantClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVSBlooms(on: root)
        addIVSStems(on: root)
        addIVSLeaves(on: root)
        addIVSBees(on: root)
        addIVSDew(on: root)
        addIVSGrass(on: root)
        addIVSButterfly(on: root)
        addIVSStone(on: root)
        addIVSSoil(on: root)
        addIVSCloth(on: root)
        addIVSBase(on: root)
        addIVSShadow(on: root)
        polishSoftPennantClockBarnMossCrestMaterials(on: root)
    }

    private static func addIVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVSStems(on root: SCNNode) {
        if root.childNode(withName: "htIVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVSBees(on root: SCNNode) {
        if root.childNode(withName: "htIVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVSDew(on root: SCNNode) {
        if root.childNode(withName: "htIVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVSStone(on root: SCNNode) {
        if root.childNode(withName: "htIVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVSBase(on root: SCNNode) {
        if root.childNode(withName: "htIVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
