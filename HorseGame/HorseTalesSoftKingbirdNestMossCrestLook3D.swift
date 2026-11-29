import SceneKit
import UIKit

/// Soft HT SoftKingbirdNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingbirdNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBICBlooms(on: root)
        addBICStems(on: root)
        addBICLeaves(on: root)
        addBICBees(on: root)
        addBICDew(on: root)
        addBICGrass(on: root)
        addBICButterfly(on: root)
        addBICStone(on: root)
        addBICSoil(on: root)
        addBICCloth(on: root)
        addBICBase(on: root)
        addBICShadow(on: root)
        polishSoftKingbirdNestMossCrestMaterials(on: root)
    }

    private static func addBICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingbirdNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBICStems(on root: SCNNode) {
        if root.childNode(withName: "htBICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingbirdNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingbirdNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBICBees(on root: SCNNode) {
        if root.childNode(withName: "htBICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingbirdNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBICDew(on root: SCNNode) {
        if root.childNode(withName: "htBICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingbirdNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBICGrass(on root: SCNNode) {
        if root.childNode(withName: "htBICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingbirdNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingbirdNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBICStone(on root: SCNNode) {
        if root.childNode(withName: "htBICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingbirdNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBICSoil(on root: SCNNode) {
        if root.childNode(withName: "htBICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingbirdNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBICCloth(on root: SCNNode) {
        if root.childNode(withName: "htBICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingbirdNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBICBase(on root: SCNNode) {
        if root.childNode(withName: "htBICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingbirdNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBICShadow(on root: SCNNode) {
        if root.childNode(withName: "htBICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBICShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingbirdNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingbirdNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
