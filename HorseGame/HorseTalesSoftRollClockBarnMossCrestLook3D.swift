import SceneKit
import UIKit

/// Soft HT SoftRollClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTABlooms(on: root)
        addJTAStems(on: root)
        addJTALeaves(on: root)
        addJTABees(on: root)
        addJTADew(on: root)
        addJTAGrass(on: root)
        addJTAButterfly(on: root)
        addJTAStone(on: root)
        addJTASoil(on: root)
        addJTACloth(on: root)
        addJTABase(on: root)
        addJTAShadow(on: root)
        polishSoftRollClockBarnMossCrestMaterials(on: root)
    }

    private static func addJTABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTAStems(on root: SCNNode) {
        if root.childNode(withName: "htJTAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTABees(on root: SCNNode) {
        if root.childNode(withName: "htJTABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTADew(on root: SCNNode) {
        if root.childNode(withName: "htJTADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTAStone(on root: SCNNode) {
        if root.childNode(withName: "htJTAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTASoil(on root: SCNNode) {
        if root.childNode(withName: "htJTASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTACloth(on root: SCNNode) {
        if root.childNode(withName: "htJTACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTABase(on root: SCNNode) {
        if root.childNode(withName: "htJTABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
