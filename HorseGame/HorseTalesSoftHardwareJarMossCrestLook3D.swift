import SceneKit
import UIKit

/// Soft HT SoftHardwareJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardwareJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYRBlooms(on: root)
        addCYRStems(on: root)
        addCYRLeaves(on: root)
        addCYRBees(on: root)
        addCYRDew(on: root)
        addCYRGrass(on: root)
        addCYRButterfly(on: root)
        addCYRStone(on: root)
        addCYRSoil(on: root)
        addCYRCloth(on: root)
        addCYRBase(on: root)
        addCYRShadow(on: root)
        polishSoftHardwareJarMossCrestMaterials(on: root)
    }

    private static func addCYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardwareJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYRStems(on root: SCNNode) {
        if root.childNode(withName: "htCYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardwareJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardwareJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYRBees(on root: SCNNode) {
        if root.childNode(withName: "htCYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardwareJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYRDew(on root: SCNNode) {
        if root.childNode(withName: "htCYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardwareJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardwareJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardwareJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYRStone(on root: SCNNode) {
        if root.childNode(withName: "htCYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardwareJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardwareJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardwareJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYRBase(on root: SCNNode) {
        if root.childNode(withName: "htCYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardwareJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardwareJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardwareJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
