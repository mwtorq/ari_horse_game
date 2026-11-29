import SceneKit
import UIKit

/// Soft HT SoftWreathClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFMBlooms(on: root)
        addJFMStems(on: root)
        addJFMLeaves(on: root)
        addJFMBees(on: root)
        addJFMDew(on: root)
        addJFMGrass(on: root)
        addJFMButterfly(on: root)
        addJFMStone(on: root)
        addJFMSoil(on: root)
        addJFMCloth(on: root)
        addJFMBase(on: root)
        addJFMShadow(on: root)
        polishSoftWreathClockBarnMossCrestMaterials(on: root)
    }

    private static func addJFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFMStems(on root: SCNNode) {
        if root.childNode(withName: "htJFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFMBees(on root: SCNNode) {
        if root.childNode(withName: "htJFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFMDew(on root: SCNNode) {
        if root.childNode(withName: "htJFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFMStone(on root: SCNNode) {
        if root.childNode(withName: "htJFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFMBase(on root: SCNNode) {
        if root.childNode(withName: "htJFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
