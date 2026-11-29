import SceneKit
import UIKit

/// Soft HT SoftMedCabinetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedCabinetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBARBlooms(on: root)
        addBARStems(on: root)
        addBARLeaves(on: root)
        addBARBees(on: root)
        addBARDew(on: root)
        addBARGrass(on: root)
        addBARButterfly(on: root)
        addBARStone(on: root)
        addBARSoil(on: root)
        addBARCloth(on: root)
        addBARBase(on: root)
        addBARShadow(on: root)
        polishSoftMedCabinetMossCrestMaterials(on: root)
    }

    private static func addBARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedCabinetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBARStems(on root: SCNNode) {
        if root.childNode(withName: "htBARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedCabinetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedCabinetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBARBees(on root: SCNNode) {
        if root.childNode(withName: "htBARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedCabinetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBARDew(on root: SCNNode) {
        if root.childNode(withName: "htBARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedCabinetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBARGrass(on root: SCNNode) {
        if root.childNode(withName: "htBARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedCabinetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedCabinetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBARStone(on root: SCNNode) {
        if root.childNode(withName: "htBARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedCabinetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBARSoil(on root: SCNNode) {
        if root.childNode(withName: "htBARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedCabinetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBARCloth(on root: SCNNode) {
        if root.childNode(withName: "htBARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedCabinetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBARBase(on root: SCNNode) {
        if root.childNode(withName: "htBARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedCabinetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBARShadow(on root: SCNNode) {
        if root.childNode(withName: "htBARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBARShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedCabinetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedCabinetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
