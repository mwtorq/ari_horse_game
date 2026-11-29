import SceneKit
import UIKit

/// Soft HT SoftHoseNozzleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseNozzleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQEBlooms(on: root)
        addFQEStems(on: root)
        addFQELeaves(on: root)
        addFQEBees(on: root)
        addFQEDew(on: root)
        addFQEGrass(on: root)
        addFQEButterfly(on: root)
        addFQEStone(on: root)
        addFQESoil(on: root)
        addFQECloth(on: root)
        addFQEBase(on: root)
        addFQEShadow(on: root)
        polishSoftHoseNozzleBarnMossCrestMaterials(on: root)
    }

    private static func addFQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseNozzleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQEStems(on root: SCNNode) {
        if root.childNode(withName: "htFQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseNozzleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseNozzleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQEBees(on root: SCNNode) {
        if root.childNode(withName: "htFQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseNozzleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQEDew(on root: SCNNode) {
        if root.childNode(withName: "htFQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseNozzleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseNozzleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseNozzleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQEStone(on root: SCNNode) {
        if root.childNode(withName: "htFQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseNozzleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQESoil(on root: SCNNode) {
        if root.childNode(withName: "htFQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseNozzleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQECloth(on root: SCNNode) {
        if root.childNode(withName: "htFQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseNozzleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQEBase(on root: SCNNode) {
        if root.childNode(withName: "htFQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseNozzleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseNozzleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseNozzleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
