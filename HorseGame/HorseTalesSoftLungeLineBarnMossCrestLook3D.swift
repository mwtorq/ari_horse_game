import SceneKit
import UIKit

/// Soft HT SoftLungeLineBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeLineBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLOBlooms(on: root)
        addFLOStems(on: root)
        addFLOLeaves(on: root)
        addFLOBees(on: root)
        addFLODew(on: root)
        addFLOGrass(on: root)
        addFLOButterfly(on: root)
        addFLOStone(on: root)
        addFLOSoil(on: root)
        addFLOCloth(on: root)
        addFLOBase(on: root)
        addFLOShadow(on: root)
        polishSoftLungeLineBarnMossCrestMaterials(on: root)
    }

    private static func addFLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeLineBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLOStems(on root: SCNNode) {
        if root.childNode(withName: "htFLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeLineBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeLineBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLOBees(on root: SCNNode) {
        if root.childNode(withName: "htFLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeLineBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLODew(on root: SCNNode) {
        if root.childNode(withName: "htFLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeLineBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeLineBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeLineBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLOStone(on root: SCNNode) {
        if root.childNode(withName: "htFLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeLineBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeLineBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeLineBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLOBase(on root: SCNNode) {
        if root.childNode(withName: "htFLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeLineBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLungeLineBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeLineBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
