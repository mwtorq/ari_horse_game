import SceneKit
import UIKit

/// Soft HT SoftPastureTPostBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureTPostBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZEBlooms(on: root)
        addGZEStems(on: root)
        addGZELeaves(on: root)
        addGZEBees(on: root)
        addGZEDew(on: root)
        addGZEGrass(on: root)
        addGZEButterfly(on: root)
        addGZEStone(on: root)
        addGZESoil(on: root)
        addGZECloth(on: root)
        addGZEBase(on: root)
        addGZEShadow(on: root)
        polishSoftPastureTPostBarnMossCrestMaterials(on: root)
    }

    private static func addGZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureTPostBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZEStems(on root: SCNNode) {
        if root.childNode(withName: "htGZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureTPostBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureTPostBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZEBees(on root: SCNNode) {
        if root.childNode(withName: "htGZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureTPostBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZEDew(on root: SCNNode) {
        if root.childNode(withName: "htGZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureTPostBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureTPostBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureTPostBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZEStone(on root: SCNNode) {
        if root.childNode(withName: "htGZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureTPostBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZESoil(on root: SCNNode) {
        if root.childNode(withName: "htGZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureTPostBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZECloth(on root: SCNNode) {
        if root.childNode(withName: "htGZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureTPostBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZEBase(on root: SCNNode) {
        if root.childNode(withName: "htGZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureTPostBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureTPostBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureTPostBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
