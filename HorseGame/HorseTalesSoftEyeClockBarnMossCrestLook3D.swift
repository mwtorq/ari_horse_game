import SceneKit
import UIKit

/// Soft HT SoftEyeClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFIBlooms(on: root)
        addKFIStems(on: root)
        addKFILeaves(on: root)
        addKFIBees(on: root)
        addKFIDew(on: root)
        addKFIGrass(on: root)
        addKFIButterfly(on: root)
        addKFIStone(on: root)
        addKFISoil(on: root)
        addKFICloth(on: root)
        addKFIBase(on: root)
        addKFIShadow(on: root)
        polishSoftEyeClockBarnMossCrestMaterials(on: root)
    }

    private static func addKFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFIStems(on root: SCNNode) {
        if root.childNode(withName: "htKFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFIBees(on root: SCNNode) {
        if root.childNode(withName: "htKFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFIDew(on root: SCNNode) {
        if root.childNode(withName: "htKFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFIStone(on root: SCNNode) {
        if root.childNode(withName: "htKFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFISoil(on root: SCNNode) {
        if root.childNode(withName: "htKFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFICloth(on root: SCNNode) {
        if root.childNode(withName: "htKFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFIBase(on root: SCNNode) {
        if root.childNode(withName: "htKFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEyeClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
