import SceneKit
import UIKit

/// Soft HT SoftPhoebeShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhoebeShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHEBlooms(on: root)
        addBHEStems(on: root)
        addBHELeaves(on: root)
        addBHEBees(on: root)
        addBHEDew(on: root)
        addBHEGrass(on: root)
        addBHEButterfly(on: root)
        addBHEStone(on: root)
        addBHESoil(on: root)
        addBHECloth(on: root)
        addBHEBase(on: root)
        addBHEShadow(on: root)
        polishSoftPhoebeShelfMossCrestMaterials(on: root)
    }

    private static func addBHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhoebeShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHEStems(on root: SCNNode) {
        if root.childNode(withName: "htBHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhoebeShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhoebeShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHEBees(on root: SCNNode) {
        if root.childNode(withName: "htBHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhoebeShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHEDew(on root: SCNNode) {
        if root.childNode(withName: "htBHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhoebeShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhoebeShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhoebeShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHEStone(on root: SCNNode) {
        if root.childNode(withName: "htBHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhoebeShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHESoil(on root: SCNNode) {
        if root.childNode(withName: "htBHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhoebeShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHECloth(on root: SCNNode) {
        if root.childNode(withName: "htBHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhoebeShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHEBase(on root: SCNNode) {
        if root.childNode(withName: "htBHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhoebeShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhoebeShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhoebeShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
