import SceneKit
import UIKit

/// Soft HT SoftRosetteClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISABlooms(on: root)
        addISAStems(on: root)
        addISALeaves(on: root)
        addISABees(on: root)
        addISADew(on: root)
        addISAGrass(on: root)
        addISAButterfly(on: root)
        addISAStone(on: root)
        addISASoil(on: root)
        addISACloth(on: root)
        addISABase(on: root)
        addISAShadow(on: root)
        polishSoftRosetteClockBarnMossCrestMaterials(on: root)
    }

    private static func addISABlooms(on root: SCNNode) {
        if root.childNode(withName: "htISABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISAStems(on root: SCNNode) {
        if root.childNode(withName: "htISAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISALeaves(on root: SCNNode) {
        if root.childNode(withName: "htISALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISABees(on root: SCNNode) {
        if root.childNode(withName: "htISABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISADew(on root: SCNNode) {
        if root.childNode(withName: "htISADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISAGrass(on root: SCNNode) {
        if root.childNode(withName: "htISAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISAStone(on root: SCNNode) {
        if root.childNode(withName: "htISAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISASoil(on root: SCNNode) {
        if root.childNode(withName: "htISASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISACloth(on root: SCNNode) {
        if root.childNode(withName: "htISACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISABase(on root: SCNNode) {
        if root.childNode(withName: "htISABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISAShadow(on root: SCNNode) {
        if root.childNode(withName: "htISAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
