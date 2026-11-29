import SceneKit
import UIKit

/// Soft HT SoftSeedPacketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeedPacketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIwiBlooms(on: root)
        addIwiStems(on: root)
        addIwiLeaves(on: root)
        addIwiBees(on: root)
        addIwiDew(on: root)
        addIwiGrass(on: root)
        addIwiButterfly(on: root)
        addIwiStone(on: root)
        addIwiSoil(on: root)
        addIwiCloth(on: root)
        addIwiBase(on: root)
        addIwiShadow(on: root)
        polishSoftSeedPacketMossCrestMaterials(on: root)
    }

    private static func addIwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeedPacketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwiStems(on root: SCNNode) {
        if root.childNode(withName: "htIwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeedPacketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeedPacketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwiBees(on root: SCNNode) {
        if root.childNode(withName: "htIwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeedPacketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwiDew(on root: SCNNode) {
        if root.childNode(withName: "htIwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeedPacketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeedPacketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeedPacketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwiStone(on root: SCNNode) {
        if root.childNode(withName: "htIwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeedPacketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedPacketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedPacketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwiBase(on root: SCNNode) {
        if root.childNode(withName: "htIwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedPacketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeedPacketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeedPacketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
